From: "ryneeverett" <ryneeverett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] nixos/firejail: update and test wrappedPackages
Date: Sat, 02 Jan 2021 08:36:04 +0000
Message-ID: <108204.patch.1457baf99021@nixpkgs.nixlore.dev>
In-Reply-To: <108204@nixpkgs.nixlore.dev>
References: <108204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108204/commits/1457baf990212b428d7e2f097b993d9d85df30b0
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Remove unnecessary buildInputs and add indentation per review of the
original PR #45469.
- Warn that desktop files won't be firejailed if they have an absolute
path per discussion in #45469.
- Update wrappedPackages to use runtimeShell and exec per #70477.
- Test that wrappedPackages works.
---
 nixos/modules/programs/firejail.nix | 19 +++++++++++--------
 nixos/tests/firejail.nix            |  6 ++++++
 2 files changed, 17 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/programs/firejail.nix b/nixos/modules/programs/firejail.nix
index 83a682ef1e2b..494fbf80f9fb 100644
--- a/nixos/modules/programs/firejail.nix
+++ b/nixos/modules/programs/firejail.nix
@@ -42,16 +42,17 @@ let
     pkgs.symlinkJoin {
       name = "firejail-" + pkg.name;
       paths = [ pkg ];
-      buildInputs = with pkgs; [ tree ];
       postBuild = ''
+        [[ -d "$out/share/applications" ]] && grep -q -R Exec=/ "$out/share/applications" && \
+          >&2 echo "WARNING: ${pkg.name} desktop file is not firejailed."
         for bin in $(find "$out/bin" -type l); do
-        oldbin="$(readlink "$bin")" 
-        rm "$bin"
-        cat <<_EOF >"$bin"
-        #!${pkgs.stdenv.shell} -e
-        /run/wrappers/bin/firejail "$oldbin" "\$@"
+          oldbin="$(readlink "$bin")"
+          rm "$bin"
+          cat <<_EOF >"$bin"
+        #! ${pkgs.runtimeShell} -e
+        exec /run/wrappers/bin/firejail "$oldbin" "\$@"
         _EOF
-        chmod 0755 "$bin"
+          chmod 0755 "$bin"
         done
       '';
     }
@@ -119,7 +120,9 @@ in {
         Compared to <option>wrappedBinaries</option>,
         this e.g. has the advantage of providing desktop entries and icons.
         However, you should be careful about using these packages'
-        libraries as they will not be wrapped.
+        libraries as they will not be wrapped. Note also that applications may
+        not be firejailed if invoked via a desktop file that specifies an
+        absolute path to the unwrapped binary.
       '';
     };
   };
diff --git a/nixos/tests/firejail.nix b/nixos/tests/firejail.nix
index 6c42c37b2813..13e864791a57 100644
--- a/nixos/tests/firejail.nix
+++ b/nixos/tests/firejail.nix
@@ -16,6 +16,7 @@ import ./make-test-python.nix ({ pkgs, ...} : {
           extraArgs = [ "--private=~/firejail-home" ];
         };
       };
+      wrappedPackages = [ pkgs.zsh ];
     };
 
     systemd.services.setupFirejailTest = {
@@ -86,6 +87,11 @@ import ./make-test-python.nix ({ pkgs, ...} : {
     machine.fail(
         "sudo -u alice firejail --private-tmp --output=/tmp/foo 'bash -c $(id>/tmp/vuln2;echo id)' && cat /tmp/vuln2"
     )
+
+    # Test path acl with wrapped program
+    machine.succeed("sudo -u alice zsh -c 'cat ~/public' | grep -q publ1c")
+    machine.fail("sudo -u alice zsh -c 'cat ~/.password-store/secret' | grep -q s3cret")
+    machine.fail("sudo -u alice zsh -c 'cat ~/my-secrets/secret' | grep -q s3cret")
   '';
 })
 
