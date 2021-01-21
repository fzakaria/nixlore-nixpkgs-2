From: "Souvik Sen" <nixpkgs-commits@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gzstream: init at 1.5
Date: Thu, 21 Jan 2021 12:57:00 +0000
Message-ID: <110330.patch.8d6960141862@nixpkgs.nixlore.dev>
In-Reply-To: <110330@nixpkgs.nixlore.dev>
References: <110330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110330/commits/8d69601418620eaa445653eddc4326d184dd3bdd
X-GitHub-Login: invokesus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/gzstream/default.nix            | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/libraries/gzstream/default.nix

diff --git a/pkgs/development/libraries/gzstream/default.nix b/pkgs/development/libraries/gzstream/default.nix
new file mode 100644
index 000000000000..74ff1124436d
--- /dev/null
+++ b/pkgs/development/libraries/gzstream/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, lib, fetchurl, zlib }:
+
+stdenv.mkDerivation rec {
+  pname = "gzstream";
+  version = "1.5";
+
+  src = fetchurl {
+    url = "https://archive.org/download/httpswww.cs.unc.eduresearchcompgeomgzstreamgzstream.tgz/gzstream.tgz";
+    sha256 = "00y19pqjsdj5zcrx4p9j56pl73vayfwnb7y2hvp423nx0cwv5b4r";
+  };
+
+  buildInputs = [ zlib ];
+
+  # Remove precompiled object file.
+  preBuild = ''
+    rm gzstream.o
+  '';
+
+  doCheck = true;
+  checkTarget = "test";
+
+  # The makefile supplied doesn't provide an install target.
+  installPhase = ''
+    mkdir -p $out/{include,lib}
+    cp gzstream.h $out/include
+    cp libgzstream.a $out/lib
+  '';
+
+  meta = with lib; {
+    description = "A small library for providing zlib functionality in a C++ iostream";
+    homepage = "https://www.cs.unc.edu/Research/compgeom/gzstream";
+    license = licenses.lgpl21Plus;
+    maintainers = [ teams.deshaw.members ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2ecb5d9dd090..c93d8d4b0502 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13992,6 +13992,8 @@ in
 
   gwenhywfar = callPackage ../development/libraries/aqbanking/gwenhywfar.nix { };
 
+  gzstream = callPackage ../development/libraries/gzstream { };
+
   hamlib = callPackage ../development/libraries/hamlib { };
 
   heimdal = callPackage ../development/libraries/kerberos/heimdal.nix {
