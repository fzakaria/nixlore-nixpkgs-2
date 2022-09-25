From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tools/audio/loudgain: init at 0.6.8
Date: Sun, 25 Sep 2022 16:09:33 +0000
Message-ID: <192905.patch.b610431cf664@nixpkgs.nixlore.dev>
In-Reply-To: <192905@nixpkgs.nixlore.dev>
References: <192905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192905/commits/b610431cf664b5d7e355562aad41bc3be9d3ac6b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Moonbase59/loudgain
---
 pkgs/tools/audio/loudgain/default.nix | 26 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/tools/audio/loudgain/default.nix

diff --git a/pkgs/tools/audio/loudgain/default.nix b/pkgs/tools/audio/loudgain/default.nix
new file mode 100644
index 000000000000..9d4a9444b7fc
--- /dev/null
+++ b/pkgs/tools/audio/loudgain/default.nix
@@ -0,0 +1,26 @@
+{ lib, stdenv, fetchFromGitHub, cmake, pkg-config, ffmpeg, libebur128
+, libresample, taglib, zlib }:
+
+stdenv.mkDerivation rec {
+  pname = "loudgain";
+  version = "0.6.8";
+
+  src = fetchFromGitHub {
+    owner = "Moonbase59";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-XLj+n0GlY/GAkJlW2JVMd0jxMzgdv/YeSTuF6QUIGwU=";
+  };
+
+  nativeBuildInputs = [ cmake pkg-config ];
+  buildInputs = [ ffmpeg libebur128 libresample taglib zlib ];
+
+  postInstall = ''
+    sed -e "1aPATH=$out/bin:\$PATH" -i "$out/bin/rgbpm"
+  '';
+
+  meta = src.meta // {
+    license = lib.licenses.free;
+    maintainers = with lib.maintainers; [ ehmry ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 16a816ef2f09..57bb1f33cf5b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8254,6 +8254,8 @@ with pkgs;
 
   lottieconverter = callPackage ../tools/misc/lottieconverter { };
 
+  loudgain = callPackage ../tools/audio/loudgain/default.nix { };
+
   lpcnetfreedv = callPackage ../development/libraries/lpcnetfreedv { };
 
   lsd = callPackage ../tools/misc/lsd { };
