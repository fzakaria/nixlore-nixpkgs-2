From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darknet: init at 2022-05-05
Date: Thu, 28 Apr 2022 16:57:02 +0000
Message-ID: <170794.patch.2ef923849fa3@nixpkgs.nixlore.dev>
In-Reply-To: <170794@nixpkgs.nixlore.dev>
References: <170794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170794/commits/2ef923849fa339b93bb344d5a474794b6314d5de
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/misc/darknet/default.nix                | 67 ++++++++++++++++++++
 pkgs/misc/darknet/remove-default-flags.patch | 13 ++++
 pkgs/top-level/all-packages.nix              |  2 +
 3 files changed, 82 insertions(+)
 create mode 100644 pkgs/misc/darknet/default.nix
 create mode 100644 pkgs/misc/darknet/remove-default-flags.patch

diff --git a/pkgs/misc/darknet/default.nix b/pkgs/misc/darknet/default.nix
new file mode 100644
index 000000000000..7d23bf980089
--- /dev/null
+++ b/pkgs/misc/darknet/default.nix
@@ -0,0 +1,67 @@
+{ stdenv
+, lib
+, opencv2
+, fetchFromGitHub
+, cudaPackages
+, pkg-config
+, enableCuda ? false
+, enableCuDNN ? false
+, enableOpenCV ? false
+, enableOpenMP ? true
+, enableDebug ? false
+}:
+let
+  bool2str = b: if b then "1" else "0"; # what is this function from nixpkgs?
+in stdenv.mkDerivation {
+  name = "darknet";
+  version = "unstable-2022-05-05";
+
+  src = fetchFromGitHub {
+    owner = "pjreddie";
+    repo = "darknet";
+    rev = "b1ab3da442574364f82c09313a58f7fc93cea2bd";
+    sha256 = "sha256-3/rJU2l4VQGySnviRo+PasydKEbY+By9574rAa5xTUM=";
+  };
+
+  patches = [ ./remove-default-flags.patch ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [ ]
+    ++ lib.optionals enableCuda [ cudaPackages.cudatoolkit ]
+    ++ lib.optionals enableCuDNN [ cudaPackages.cudnn ]
+    ++ lib.optionals enableOpenCV [ (opencv2.override {enableGtk2 = true; }).dev ]
+  ;
+
+  makeFlags = [
+    "GPU=${bool2str enableCuda}"
+    "CUDNN=${bool2str enableCuDNN}"
+    "OPENCV=${bool2str enableOpenCV}"
+    "OPENMP=${bool2str enableOpenMP}"
+    "DEBUG=${bool2str enableDebug}" # is there any nixpkgs specific way to enable debugging that could propagate to this?
+  ];
+
+  installPhase = ''
+    mkdir $out/{bin,lib} -p
+    install -m 755 darknet $out/bin
+    install -m 755 libdarknet.a $out/lib
+    install -m 755 libdarknet.so $out/lib
+    ln -s include $out/include
+    for version in 3.7 3.8 3.9 3.10; do
+      mkdir -p $out/lib/python$version/site-packages/darknet
+      install -m 755 python/darknet.py $out/lib/python$version/site-packages/darknet/__init__.py
+      sed "s;libdarknet.so;$out/lib/libdarknet.so;" -i $out/lib/python$version/site-packages/darknet/__init__.py
+    done
+    ln -s $src $out/src
+  '';
+
+  meta = with lib; {
+    description = " Open source neural networks in C";
+    homepage = "https://pjreddie.com/darknet/";
+    license = licenses.unfree; # i am not sure
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ lucasew ];
+  };
+}
diff --git a/pkgs/misc/darknet/remove-default-flags.patch b/pkgs/misc/darknet/remove-default-flags.patch
new file mode 100644
index 000000000000..98b0c8567887
--- /dev/null
+++ b/pkgs/misc/darknet/remove-default-flags.patch
@@ -0,0 +1,13 @@
+diff --git a/Makefile b/Makefile
+index 63e15e6..5332016 100644
+--- a/Makefile
++++ b/Makefile
+@@ -1,8 +1,3 @@
+-GPU=0
+-CUDNN=0
+-OPENCV=0
+-OPENMP=0
+-DEBUG=0
+ 
+ ARCH= -gencode arch=compute_30,code=sm_30 \
+       -gencode arch=compute_35,code=sm_35 \
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 511f3d20bcef..80fff354eb2e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33651,6 +33651,8 @@ with pkgs;
 
   colort = callPackage ../applications/misc/colort { };
 
+  darknet = callPackage ../misc/darknet { };
+
   terminal-parrot = callPackage ../applications/misc/terminal-parrot { };
 
   epson-alc1100 = callPackage ../misc/drivers/epson-alc1100 { };
