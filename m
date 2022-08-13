From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] serenity.serenity-headers: refactor into own file
Date: Sat, 13 Aug 2022 19:36:51 +0000
Message-ID: <186484.patch.491e4140ec9f@nixpkgs.nixlore.dev>
In-Reply-To: <186484@nixpkgs.nixlore.dev>
References: <186484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484/commits/491e4140ec9f854b6892aa156d0d0e814f945d88
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/serenity/default.nix | 18 ++---------------
 pkgs/os-specific/serenity/headers.nix | 28 +++++++++++++++++++++++++++
 pkgs/os-specific/serenity/rootfs.nix  | 18 -----------------
 3 files changed, 30 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/os-specific/serenity/headers.nix

diff --git a/pkgs/os-specific/serenity/default.nix b/pkgs/os-specific/serenity/default.nix
index 024d0b953c45..949b170d9c18 100644
--- a/pkgs/os-specific/serenity/default.nix
+++ b/pkgs/os-specific/serenity/default.nix
@@ -33,6 +33,8 @@ let
 
   rootfs = callPackage ./rootfs.nix { inherit stdenv src version; };
 
+  serenity-headers = callPackage ./headers.nix { inherit src version; };
+
   mkLibrary = pname: deps:
     stdenvNoCC.mkDerivation {
       inherit pname version;
@@ -100,22 +102,6 @@ let
       platforms = platforms.serenity;
     };
   };
-
-  serenity-headers = runCommand "serenity-headers" {}
-    ''
-      cd ${src}
-      FILES=$(find \
-              AK \
-              Kernel/API \
-              Kernel/Arch \
-              Userland/Libraries/LibC \
-              -name '*.h' -print)
-      for header in $FILES; do
-        target=$(echo "$header" | sed -e "s|Userland/Libraries/LibC||")
-        mkdir -p "$(dirname "$out/include/$target")"
-        cp "$header" "$out/include/$target"
-      done
-    '';
 in
 libraries // overrides libraries // {
   inherit DynamicLoader rootfs serenity-headers;
diff --git a/pkgs/os-specific/serenity/headers.nix b/pkgs/os-specific/serenity/headers.nix
new file mode 100644
index 000000000000..97c24e344dc1
--- /dev/null
+++ b/pkgs/os-specific/serenity/headers.nix
@@ -0,0 +1,28 @@
+{ lib
+, runCommand
+, src
+, version
+}:
+runCommand "serenity-headers-${version}" {
+  meta = with lib; {
+    description = "Header files for the SerenityOS kernel and LibC";
+    homepage = "https://serenityos.org";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ emilytrau ];
+    platforms = platforms.serenity;
+  };
+}
+''
+  cd ${src}
+  FILES=$(find \
+          AK \
+          Kernel/API \
+          Kernel/Arch \
+          Userland/Libraries/LibC \
+          -name '*.h' -print)
+  for header in $FILES; do
+    target=$(echo "$header" | sed -e "s|Userland/Libraries/LibC||")
+    mkdir -p "$(dirname "$out/include/$target")"
+    cp "$header" "$out/include/$target"
+  done
+''
diff --git a/pkgs/os-specific/serenity/rootfs.nix b/pkgs/os-specific/serenity/rootfs.nix
index c0020a5fb122..7aeb2fe021fb 100644
--- a/pkgs/os-specific/serenity/rootfs.nix
+++ b/pkgs/os-specific/serenity/rootfs.nix
@@ -76,24 +76,6 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  passthru = {
-    headers = runCommand "serenity-headers" {}
-      ''
-        cd ${src}
-        FILES=$(find \
-                AK \
-                Kernel/API \
-                Kernel/Arch \
-                Userland/Libraries/LibC \
-                -name '*.h' -print)
-        for header in $FILES; do
-          target=$(echo "$header" | sed -e "s|Userland/Libraries/LibC||")
-          mkdir -p "$(dirname "$out/include/$target")"
-          cp "$header" "$out/include/$target"
-        done
-      '';
-  };
-
   meta = with lib; {
     description = "Graphical Unix-like operating system for desktop computers";
     homepage = "https://serenityos.org";
