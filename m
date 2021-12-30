From: "lutzmor" <moritz.lutz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] fix for broken build of jetbrains sdk on darwin
Date: Thu, 30 Dec 2021 15:09:43 +0000
Message-ID: <152723.patch.6dc654fad2a1@nixpkgs.nixlore.dev>
In-Reply-To: <152723@nixpkgs.nixlore.dev>
References: <152723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152723/commits/6dc654fad2a1e5622dc71c9c57d55a47572e0b0f
X-GitHub-Login: lutzmor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/jetbrains-jdk/prebuild.nix      | 42 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  6 ++-
 2 files changed, 46 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/compilers/jetbrains-jdk/prebuild.nix

diff --git a/pkgs/development/compilers/jetbrains-jdk/prebuild.nix b/pkgs/development/compilers/jetbrains-jdk/prebuild.nix
new file mode 100644
index 000000000000..e243d4815c51
--- /dev/null
+++ b/pkgs/development/compilers/jetbrains-jdk/prebuild.nix
@@ -0,0 +1,42 @@
+{ lib, openjdk11, fetchurl, jetbrains, stdenv }:
+
+openjdk11.overrideAttrs (oldAttrs: rec {
+  pname = "jetbrains-jdk";
+  version = "1751.21";
+  darwinVersion = if stdenv.isAarch64 then "11_0_13-osx-aarch64-b${version}" else "11_0_13-osx-x64-b${version}"; 
+  src = fetchurl {
+    url = "https://cache-redirector.jetbrains.com/intellij-jbr/jbrsdk-${darwinVersion}.tar.gz";
+    sha256 = "sha256-ZU3TEm5n3oYFp82Uo+vHEzZcwdY6thVt1l8CSbBk43o=";
+  };
+  patches = [];
+  
+  unpackCmd = "mkdir jdk; pushd jdk; tar -xzf $src; popd";
+  installPhase = ''
+    cd ..;
+    mv $sourceRoot/jbrsdk $out;
+  '';  
+  
+  postFixup = ''
+  '';  
+
+  meta = with lib; {
+    description = "An OpenJDK fork to better support Jetbrains's products.";
+    longDescription = ''
+     JetBrains Runtime is a runtime environment for running IntelliJ Platform
+     based products on Windows, Mac OS X, and Linux. JetBrains Runtime is
+     based on OpenJDK project with some modifications. These modifications
+     include: Subpixel Anti-Aliasing, enhanced font rendering on Linux, HiDPI
+     support, ligatures, some fixes for native crashes not presented in
+     official build, and other small enhancements.
+
+     JetBrains Runtime is not a certified build of OpenJDK. Please, use at
+     your own risk.
+    '';
+    homepage = "https://confluence.jetbrains.com/display/JBR/JetBrains+Runtime";
+    inherit (openjdk11.meta) license platforms mainProgram;
+    maintainers = with maintainers; [ edwtjo petabyteboy ];
+  };
+  passthru = oldAttrs.passthru // {
+    home = "${jetbrains.jdk}/Contents/Home";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2f2d20a29015..a4dc6591c158 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1,4 +1,4 @@
-/* The top-level package collection of nixpkgs.
+\/* The top-level package collection of nixpkgs.
  * It is sorted by categories corresponding to the folder names
  * in the /pkgs folder. Inside the categories packages are roughly
  * sorted by alphabet, but strict sorting has been long lost due
@@ -25769,7 +25769,9 @@ with pkgs;
     vmopts = config.jetbrains.vmopts or null;
     jdk = jetbrains.jdk;
   }) // {
-    jdk = callPackage ../development/compilers/jetbrains-jdk {  };
+    sourcebuild = callPackage ../development/compilers/jetbrains-jdk/default.nix {  };
+    prebuild = callPackage ../development/compilers/jetbrains-jdk/prebuild.nix {  };
+    jdk = if stdenv.isDarwin then jetbrains.prebuild else jetbrains.sourcebuild;
   });
 
   jmusicbot = callPackage ../applications/audio/jmusicbot { };
