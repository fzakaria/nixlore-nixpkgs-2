From: "ryneeverett" <ryneeverett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] nixos/firejail: Don't hardcode wrapperDir path
Date: Sat, 02 Jan 2021 08:36:08 +0000
Message-ID: <108204.patch.c7801c7cbbff@nixpkgs.nixlore.dev>
In-Reply-To: <108204@nixpkgs.nixlore.dev>
References: <108204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108204/commits/c7801c7cbbff3c4170b555cf4102c5c87ea0a667
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/firejail.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/firejail.nix b/nixos/modules/programs/firejail.nix
index 0e70bee6b7b0..52cc912aab37 100644
--- a/nixos/modules/programs/firejail.nix
+++ b/nixos/modules/programs/firejail.nix
@@ -27,7 +27,7 @@ let
       ''
         cat <<_EOF >$out/bin/${command}
         #! ${pkgs.runtimeShell} -e
-        exec /run/wrappers/bin/firejail ${args} -- ${toString opts.executable} "\$@"
+        exec ${config.security.wrapperDir}/firejail ${args} -- ${toString opts.executable} "\$@"
         _EOF
         chmod 0755 $out/bin/${command}
 
@@ -50,7 +50,7 @@ let
           rm "$bin"
           cat <<_EOF >"$bin"
         #! ${pkgs.runtimeShell} -e
-        exec /run/wrappers/bin/firejail "$oldbin" "\$@"
+        exec ${config.security.wrapperDir}/firejail "$oldbin" "\$@"
         _EOF
           chmod 0755 "$bin"
         done
