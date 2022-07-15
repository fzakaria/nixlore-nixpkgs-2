From: "Xavier Zwirtz" <me@xavierzwirtz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cimgui: init at 1.87
Date: Fri, 15 Jul 2022 07:51:14 +0000
Message-ID: <181578.patch.4bf540addac6@nixpkgs.nixlore.dev>
In-Reply-To: <181578@nixpkgs.nixlore.dev>
References: <181578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181578/commits/4bf540addac67160432070523cb30c9404f85c8d
X-GitHub-Login: xavierzwirtz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/imgui/cimgui.nix | 55 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/libraries/imgui/cimgui.nix

diff --git a/pkgs/development/libraries/imgui/cimgui.nix b/pkgs/development/libraries/imgui/cimgui.nix
new file mode 100644
index 000000000000..6a91497dedb6
--- /dev/null
+++ b/pkgs/development/libraries/imgui/cimgui.nix
@@ -0,0 +1,55 @@
+{ stdenv, lib, fetchFromGitHub, luajit, imgui }:
+
+stdenv.mkDerivation rec {
+  pname = "cimgui";
+  version = imgui.version;
+
+  src = fetchFromGitHub {
+    owner = "cimgui";
+    repo = "cimgui";
+    rev = version;
+    sha256 = "90PSGInYIBj8JqSOybqvtUDTa4YjRlQzNkak8jIIEkM=";
+    fetchSubmodules = false;
+  };
+
+  patchPhase = ''
+    rm cimgui.cpp
+    rm cimgui.h
+    rm -rf generator/output
+    cp -r ${imgui}/include/imgui/. imgui
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    pushd generator
+    mkdir output
+    ${luajit}/bin/luajit generator.lua gcc "internal" glfw opengl3 opengl2 sdl
+    popd
+    make cimgui.so
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/include
+    mkdir -p $out/lib
+
+    cp cimgui.h $out/include
+    cp cimgui.cpp $out/include
+    cp cimgui.so $out/lib
+    ln -s $out/lib/cimgui.so $out/lib/libcimgui.so
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Thin C-API wrapper for Dear ImGui";
+    homepage = "https://github.com/cimgui/cimgui";
+    license = licenses.mit;
+    maintainers = with maintainers; [ xavierzwirtz ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9e65d7719fae..7ba2daae468c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18327,6 +18327,8 @@ with pkgs;
 
   imgui = callPackage ../development/libraries/imgui { };
 
+  cimgui = callPackage ../development/libraries/imgui/cimgui.nix { };
+
   imlib = callPackage ../development/libraries/imlib {
     libpng = libpng12;
   };
