From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] MediaEditor: init at 0.9.8
Date: Mon, 28 Aug 2023 14:52:17 +0000
Message-ID: <251984.patch.b1cc69928a86@nixpkgs.nixlore.dev>
In-Reply-To: <251984@nixpkgs.nixlore.dev>
References: <251984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251984/commits/b1cc69928a86977a63062d45362036e045c7abf0
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/mediaeditor/default.nix             | 78 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/applications/video/mediaeditor/default.nix

diff --git a/pkgs/applications/video/mediaeditor/default.nix b/pkgs/applications/video/mediaeditor/default.nix
new file mode 100644
index 0000000000000..7108f6c4233bc
--- /dev/null
+++ b/pkgs/applications/video/mediaeditor/default.nix
@@ -0,0 +1,78 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, pkg-config
+, libass
+, ffmpeg
+, fontconfig
+, SDL2
+, expat
+, imgui
+, glew
+, glfw
+, harfbuzz
+, glib
+, pcre2
+, fribidi
+, glslang
+, spirv-tools
+, vulkan-tools
+, vulkan-loader
+, xorg
+, gmp
+}:
+
+stdenv.mkDerivation rec {
+  pname = "media-editor";
+  version = "0.9.8";
+
+  src = fetchFromGitHub {
+    owner = "opencodewin";
+    repo = "MediaEditor";
+    rev = "v${version}";
+    hash = "sha256-HS1SVI0o0mFILnz7hVSecS0qmE0yD1T2p3BKcAj2fh8=";
+    fetchSubmodules = true;
+  };
+
+  buildInputs = [
+    libass
+    ffmpeg
+    fontconfig
+    SDL2
+    expat
+    imgui
+
+    glew
+    glfw
+    harfbuzz
+    glib
+    fribidi
+    pcre2
+    glslang
+    spirv-tools
+    vulkan-tools
+    vulkan-loader
+    xorg.libXau
+    xorg.libXdmcp
+    xorg.libXext
+    xorg.libXcursor
+    xorg.libXi
+    xorg.libXfixes
+    xorg.libXrandr
+    xorg.libXScrnSaver
+    gmp
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  meta = with lib; {
+    description = "A non-linear editing software that helps you to make nice video";
+    homepage = "https://github.com/opencodewin/MediaEditor";
+    license = with licenses; [ lgpl3 ];
+    maintainers = with maintainers; [ matthewcroughan ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 63f600f3dd6bc..a532f5ab6b2f2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10673,6 +10673,8 @@ with pkgs;
       };
     };
 
+  mediaeditor = callPackage ../applications/video/mediaeditor { };
+
   mediawiki = callPackage ../servers/web-apps/mediawiki { };
 
   mediawriter = callPackage ../tools/system/mediawriter { };
