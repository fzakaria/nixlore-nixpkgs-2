From: "Julien Langlois" <yourstruly@julienlanglois.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] profile-sync-daemon: improve launch and add overlayfs option
Date: Fri, 07 Oct 2022 01:36:31 +0000
Message-ID: <194846.patch.70e21ff4ea0f@nixpkgs.nixlore.dev>
In-Reply-To: <194846@nixpkgs.nixlore.dev>
References: <194846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194846/commits/70e21ff4ea0f2bdf89fa84c9f22f608b885535fe
X-GitHub-Login: jflanglois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/desktops/profile-sync-daemon.nix | 23 ++++++++++++++++++-
 .../pr/profile-sync-daemon/package.nix        | 11 ++++++++-
 2 files changed, 32 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/desktops/profile-sync-daemon.nix b/nixos/modules/services/desktops/profile-sync-daemon.nix
index 4dccffc6debe..80b97cc66129 100644
--- a/nixos/modules/services/desktops/profile-sync-daemon.nix
+++ b/nixos/modules/services/desktops/profile-sync-daemon.nix
@@ -28,6 +28,15 @@ in
         omitted.
       '';
     };
+    overlayfsUsers = lib.mkOption {
+      type = listOf str;
+      default = [ ];
+      example = "[ \"somebody\" ]";
+      description = ''
+        The users to add to sudoers that can run psd-overlay-helper without
+        a password. See the manpage FAQ for an explanation.
+      '';
+    };
   };
 
   config = lib.mkIf cfg.enable {
@@ -53,7 +62,7 @@ in
             serviceConfig = {
               Type = "oneshot";
               RemainAfterExit = "yes";
-              ExecStart = "${pkgs.profile-sync-daemon}/bin/profile-sync-daemon sync";
+              ExecStart = "${pkgs.profile-sync-daemon}/bin/profile-sync-daemon startup";
               ExecStop = "${pkgs.profile-sync-daemon}/bin/profile-sync-daemon unsync";
             };
           };
@@ -93,5 +102,17 @@ in
         };
       };
     };
+    security.sudo.extraRules = lib.mkAfter (
+      lib.lists.optional (cfg.overlayfsUsers != [ ]) {
+        users = cfg.overlayfsUsers;
+        runAs = "ALL";
+        commands = [
+          {
+            command = "${pkgs.profile-sync-daemon}/bin/psd-overlay-helper";
+            options = [ "NOPASSWD" ];
+          }
+        ];
+      }
+    );
   };
 }
diff --git a/pkgs/by-name/pr/profile-sync-daemon/package.nix b/pkgs/by-name/pr/profile-sync-daemon/package.nix
index 4e7745cb23a3..fefae31310f8 100644
--- a/pkgs/by-name/pr/profile-sync-daemon/package.nix
+++ b/pkgs/by-name/pr/profile-sync-daemon/package.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   util-linux,
   coreutils,
+  glib,
+  procps,
 }:
 
 stdenv.mkDerivation rec {
@@ -21,12 +23,19 @@ stdenv.mkDerivation rec {
     PREFIX=\"\" DESTDIR=$out make install
     substituteInPlace $out/bin/profile-sync-daemon \
       --replace "/usr/" "$out/" \
-      --replace "sudo " "/run/wrappers/bin/sudo "
+      --replace "sudo " "/run/wrappers/bin/sudo " \
+      --replace "gdbus" "${glib}/bin/gdbus" \
+      --replace " psd-overlay-helper" " $out/bin/psd-overlay-helper" \
+      --replace "pkill" "${procps}/bin/pkill" \
+      --replace "pgrep" "${procps}/bin/pgrep"
     # $HOME detection fails (and is unnecessary)
     sed -i '/^HOME/d' $out/bin/profile-sync-daemon
     substituteInPlace $out/bin/psd-overlay-helper \
       --replace "PATH=/usr/bin:/bin" "PATH=${util-linux.bin}/bin:${coreutils}/bin" \
       --replace "sudo " "/run/wrappers/bin/sudo "
+    substituteInPlace $out/bin/psd-suspend-sync \
+      --replace "/usr" "$out" \
+      --replace "gdbus" "${glib}/bin/gdbus"
   '';
 
   meta = {
