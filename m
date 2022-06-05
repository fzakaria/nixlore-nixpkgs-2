From: "Manish Kukreja" <mkukreja@adhb.govt.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] wfdb: init at 10.6.2
Date: Sun, 05 Jun 2022 03:50:07 +0000
Message-ID: <176334.patch.d538699e1fca@nixpkgs.nixlore.dev>
In-Reply-To: <176334@nixpkgs.nixlore.dev>
References: <176334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176334/commits/d538699e1fca9833c935cba147c77bd9936a3f07
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix  |  6 ++++++
 pkgs/tools/misc/wfdb/builder.sh  | 17 +++++++++++++++++
 pkgs/tools/misc/wfdb/default.nix | 24 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 4 files changed, 49 insertions(+)
 create mode 100644 pkgs/tools/misc/wfdb/builder.sh
 create mode 100644 pkgs/tools/misc/wfdb/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a28165c3e298..f59631679f33 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14731,4 +14731,10 @@
     github = "jali-clarke";
     githubId = 17733984;
   };
+  maksteel = {
+    email = "kukreja.m@gmail.com";
+    github = "maksteel";
+    githubId = 6572855;
+    name = "Manish Kukreja";
+  };
 }
diff --git a/pkgs/tools/misc/wfdb/builder.sh b/pkgs/tools/misc/wfdb/builder.sh
new file mode 100644
index 000000000000..4fda65e51eff
--- /dev/null
+++ b/pkgs/tools/misc/wfdb/builder.sh
@@ -0,0 +1,17 @@
+set -e
+unset PATH
+for p in $buildInputs; do
+  export PATH=$p/bin${PATH:+:}$PATH
+done
+
+tar -xzf $src
+
+for d in *; do
+  if [ -d "$d" ]; then
+    cd "$d"
+    break
+  fi
+done
+
+./configure --prefix=$out
+make install
diff --git a/pkgs/tools/misc/wfdb/default.nix b/pkgs/tools/misc/wfdb/default.nix
new file mode 100644
index 000000000000..08bfb7e1906a
--- /dev/null
+++ b/pkgs/tools/misc/wfdb/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchurl, gnutar, gzip, gnumake, coreutils, gawk, gnused, gnugrep, bash, clang, which}:
+stdenv.mkDerivation {
+  name = "wfdb";
+  builder = "${bash}/bin/bash";
+  args = [ ./builder.sh ];
+  gcc = clang;
+  binutils = clang.bintools.bintools_bin;
+  buildInputs = [ gnutar gzip gnumake coreutils gawk gnused gnugrep which clang clang.bintools.bintools_bin ];
+  src = fetchurl{
+        url = https://archive.physionet.org/physiotools/wfdb.tar.gz;
+        sha256 = "6a76da12746a51bfcd1a87461c9578b6eef741933c83d7a5e5b16f605b44afdc";
+  };
+  system = builtins.currentSystem;
+  meta = with stdenv.lib; {
+  description = "A library for reading and writing files in the formats used by PhysioBank databases";
+  longDescription = ''
+    This is a set of functions (subroutines) for reading and writing files in the formats used by PhysioBank databases (among others). The WFDB library is LGPLed, and can be used by programs written in ANSI/ISO C, K&R C, C++, or Fortran, running under any operating system for which an ANSI/ISO or K&R C compiler is available, including all versions of Unix, MS-DOS, MS-Windows, the Macintosh OS, and VMS.
+  '';
+  homepage = https://archive.physionet.org/physiotools/wfdb.shtml;
+  license = licenses.lgpl2;
+  maintainers = [ maintainers.maksteel ];
+  platforms = platforms.all;
+};
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 51b8eb6f2688..088b38b8c48e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5531,6 +5531,8 @@ with pkgs;
 
   xjobs = callPackage ../tools/misc/xjobs { };
 
+  wfdb = callPackage ../tools/misc/wfdb { };
+
   xob = callPackage ../tools/X11/xob { };
 
   z-lua = callPackage ../tools/misc/z-lua { };
