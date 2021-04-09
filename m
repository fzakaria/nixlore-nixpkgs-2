From: "oxalica" <oxalicc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/binfmt: correctly handle argv0 when preserveArgvZero
Date: Fri, 09 Apr 2021 20:08:45 +0000
Message-ID: <118926.patch.0defebdd225a@nixpkgs.nixlore.dev>
In-Reply-To: <118926@nixpkgs.nixlore.dev>
References: <118926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118926/commits/0defebdd225a262d1481828710370ed7ffc3f3cf
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/binfmt.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/binfmt.nix b/nixos/modules/system/boot/binfmt.nix
index cbdf581d73a7..fb51c3900146 100644
--- a/nixos/modules/system/boot/binfmt.nix
+++ b/nixos/modules/system/boot/binfmt.nix
@@ -20,11 +20,13 @@ let
                  optionalString fixBinary "F";
   in ":${name}:${type}:${offset'}:${magicOrExtension}:${mask'}:${interpreter}:${flags}";
 
-  activationSnippet = name: { interpreter, ... }: ''
+  activationSnippet = name: { interpreter, preserveArgvZero, ... }: ''
     rm -f /run/binfmt/${name}
     cat > /run/binfmt/${name} << 'EOF'
     #!${pkgs.bash}/bin/sh
-    exec -- ${interpreter} "$@"
+    ${if preserveArgvZero && interpreter == getEmulator name
+    then ''exec -- ${interpreter} -0 "$2" "$1" "''${@:3}"'' # Correctly handle argv0 for the default QEMU emulator.
+    else ''exec -- ${interpreter} "$@"''}
     EOF
     chmod +x /run/binfmt/${name}
   '';
