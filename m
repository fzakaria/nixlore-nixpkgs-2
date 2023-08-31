From: "zzzsyyy" <me@zzzsy.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] megasync: enable nautilus extension support
Date: Thu, 31 Aug 2023 13:26:48 +0000
Message-ID: <252571.patch.a4a537a490b3@nixpkgs.nixlore.dev>
In-Reply-To: <252571@nixpkgs.nixlore.dev>
References: <252571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252571/commits/a4a537a490b3466039b79c590f5062f4b0208c59
X-GitHub-Login: zzzsyyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/megasync/default.nix | 23 +++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/megasync/default.nix b/pkgs/applications/misc/megasync/default.nix
index 79800a6c46eec..0afbb94572269 100644
--- a/pkgs/applications/misc/megasync/default.nix
+++ b/pkgs/applications/misc/megasync/default.nix
@@ -25,6 +25,7 @@
 , swig
 , unzip
 , wget
+, enableExtNautilus ? true, gnome
 }:
 mkDerivation rec {
   pname = "megasync";
@@ -64,7 +65,7 @@ mkDerivation rec {
     qtx11extras
     sqlite
     wget
-  ];
+  ] ++ lib.optional enableExtNautilus gnome.nautilus;
 
   patches = [
     # Distro and version targets attempt to use lsb_release which is broken
@@ -79,6 +80,18 @@ mkDerivation rec {
     for file in $(find src/ -type f \( -iname configure -o -iname \*.sh \) ); do
       substituteInPlace "$file" --replace "/bin/bash" "${stdenv.shell}"
     done
+    SED_COMMANDS=()
+    SED_COMMANDS+=('/MEGAShellExtThunar/s/^/# /')
+    SED_COMMANDS+=('/MEGAShellExtDolphin/s/^/# /')
+    SED_COMMANDS+=('/MEGAShellExtNemo/s/^/# /')
+    ${lib.optionalString (!enableExtNautilus) ''SED_COMMANDS+=('/MEGAShellExtNautilus/s/^/# /')''}
+    for cmd in "''${SED_COMMANDS[@]}"; do
+      sed -i "''$cmd" src/MEGA.pro
+    done
+    ${lib.optionalString enableExtNautilus ''
+      substituteInPlace src/MEGAShellExtNautilus/MEGAShellExtNautilus.pro \
+        --replace \$\$\{EXTENSIONS_PATH\} /lib/nautilus/extensions-4
+    ''}
   '';
 
   dontUseQmakeConfigure = true;
@@ -110,8 +123,14 @@ mkDerivation rec {
     cd ../..
   '';
 
+
   preBuild = ''
-    qmake CONFIG+="release" MEGA.pro
+    qmake CONFIG+="with_ext" MEGA.pro
+    ${lib.optionalString enableExtNautilus ''
+      pushd MEGAShellExtNautilus
+        DESKTOP_DESTDIR="$out" qmake PREFIX="$out" -o Makefile MEGAShellExtNautilus.pro
+      popd
+    ''}
     pushd MEGASync
       lrelease MEGASync.pro
       DESKTOP_DESTDIR="$out" qmake PREFIX="$out" -o Makefile MEGASync.pro CONFIG+=release
