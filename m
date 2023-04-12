From: "Bruno Bzeznik" <Bruno.Bzeznik@imag.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] astrometry.net: init at 0.94
Date: Wed, 12 Apr 2023 07:39:51 +0000
Message-ID: <225856.patch.01423cde0aa2@nixpkgs.nixlore.dev>
In-Reply-To: <225856@nixpkgs.nixlore.dev>
References: <225856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225856/commits/01423cde0aa211e25d7a272884bae72521341dfa
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/astrometry-net/package.nix | 32 ++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/as/astrometry-net/package.nix

diff --git a/pkgs/by-name/as/astrometry-net/package.nix b/pkgs/by-name/as/astrometry-net/package.nix
new file mode 100644
index 000000000000..80500c69df09
--- /dev/null
+++ b/pkgs/by-name/as/astrometry-net/package.nix
@@ -0,0 +1,32 @@
+{ lib, stdenv, fetchFromGitHub, python3, cairo, netpbm, libpng, libjpeg, zlib, bzip2, swig, cfitsio, pkg-config, gsl }:
+
+stdenv.mkDerivation (FinalAttr: {
+  pname = "astrometry.net";
+  version = "0.94";
+  version_date = "2023-05-01";
+
+  src = fetchFromGitHub {
+    owner = "dstndstn";
+    repo = FinalAttr.pname;
+    rev = FinalAttr.version;
+    hash = "sha256-/g9cqgcoxYQAmSdNrdAN/ZkQBu2xynOFYzfZnhKgKF8=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ python3 cairo netpbm libpng libjpeg zlib bzip2 swig cfitsio gsl ];
+  propagatedBuildInputs = with python3.pkgs; [ numpy ];
+
+  preConfigure = ''
+    patchShebangs .
+  '';
+
+  makeFlags = [ "INSTALL_DIR=$(out)" "AN_GIT_REVISION=${FinalAttr.version}" "AN_GIT_DATE=${FinalAttr.version_date}" ];
+
+  meta = with lib; {
+    description = "Automatic recognition of astronomical images";
+    homepage = "https://astrometry.net/";
+    license = licenses.gpl3Plus;
+    maintainers = [ maintainers.bzizou ];
+    platforms = platforms.unix;
+  };
+})
