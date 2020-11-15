From: =?utf-8?q?Philipp_Steinpa=C3=9F?= <philipp@xndr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gnunet-fuse: init at 0.14.0
Date: Sun, 15 Nov 2020 12:04:27 +0000
Message-ID: <103896.patch.3ba591681b10@nixpkgs.nixlore.dev>
In-Reply-To: <103896@nixpkgs.nixlore.dev>
References: <103896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103896/commits/3ba591681b106ea74187ef60a833b120a8a0fcc8
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/p2p/gnunet/fuse.nix            | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/applications/networking/p2p/gnunet/fuse.nix

diff --git a/pkgs/applications/networking/p2p/gnunet/fuse.nix b/pkgs/applications/networking/p2p/gnunet/fuse.nix
new file mode 100644
index 000000000000..93c99e92974e
--- /dev/null
+++ b/pkgs/applications/networking/p2p/gnunet/fuse.nix
@@ -0,0 +1,37 @@
+{ stdenv, fetchurl
+, fuse
+, gnunet
+, libextractor
+, libgcrypt
+, libsodium
+, pkg-config
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gnunet-fuse";
+  version = "0.14.0";
+
+  src = fetchurl {
+    url = "mirror://gnu/gnunet/${pname}-${version}.tar.gz";
+    sha256 = "sha256-Tn1HDioRnhPk+oyp0rfbWKkL9BXd4JlJn54Ym0MZ13Q=";
+  };
+
+  nativeBuildInputs= [
+    pkg-config
+  ];
+
+  buildInputs = [
+    fuse
+    gnunet
+    libextractor
+    libgcrypt
+    libsodium
+  ];
+
+
+  meta = gnunet.meta // {
+    description = "GNUnet-fuse allows you to mount directories published on GNUnet
+as read-only file-systems";
+    homepage = "https://git.gnunet.org/gnunet-fuse.git";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 115b23032375..e415f3d23577 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21368,6 +21368,8 @@ julia_15 = callPackage ../development/compilers/julia/1.5.nix {
   gnunet = callPackage ../applications/networking/p2p/gnunet { };
 
   gnunet-gtk = callPackage ../applications/networking/p2p/gnunet/gtk.nix { };
+  
+  gnunet-fuse = callPackage ../applications/networking/p2p/gnunet/fuse.nix { };
 
   gocr = callPackage ../applications/graphics/gocr { };
 
