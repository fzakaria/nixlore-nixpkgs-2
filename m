From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] libsub: init at 1.6.5
Date: Fri, 05 Nov 2021 00:58:15 +0000
Message-ID: <144680.patch.b572b734db9c@nixpkgs.nixlore.dev>
In-Reply-To: <144680@nixpkgs.nixlore.dev>
References: <144680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144680/commits/b572b734db9c530aadf0f73fd228c2ce08bb5129
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libsub/default.nix | 51 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/libraries/libsub/default.nix

diff --git a/pkgs/development/libraries/libsub/default.nix b/pkgs/development/libraries/libsub/default.nix
new file mode 100644
index 000000000000..afce808ed161
--- /dev/null
+++ b/pkgs/development/libraries/libsub/default.nix
@@ -0,0 +1,51 @@
+{ lib
+, stdenv
+, fetchurl
+, wafHook
+, python3
+, pkg-config
+, openssl
+, boost
+, libdcp
+, libcxml
+, libtool
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libsub";
+  version = "1.6.5";
+
+  src = fetchurl {
+    url = "https://carlh.net/downloads/libsub/libsub-${version}.tar.bz2";
+    sha256 = "1r66cn9p83dlwhpppf17nkps246yfjalqv1lsdmydn2yhifcpxcx";
+  };
+
+  postPatch = ''
+    substituteInPlace wscript \
+      --replace "this_version = " "this_version = 'v${version}' #" \
+      --replace "last_version = " "last_version = 'v${version}' #"
+  '';
+
+  enableParallelBuilding = true;
+
+  buildInputs = [
+    openssl
+    boost
+    libdcp
+    libcxml
+    libtool
+  ];
+
+  nativeBuildInputs = [
+    wafHook
+    python3
+    pkg-config
+  ];
+
+  meta = with lib; {
+    description = "Library to read and write subtitles in STL/SubRip/DCP/SSA format";
+    homepage = "https://carlh.net/libsub";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ lukegb ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9143eb35e880..116290653f7b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18081,6 +18081,8 @@ with pkgs;
 
   libspnav = callPackage ../development/libraries/libspnav { };
 
+  libsub = callPackage ../development/libraries/libsub { };
+
   libgsf = callPackage ../development/libraries/libgsf { };
 
   # GNU libc provides libiconv so systems with glibc don't need to build
