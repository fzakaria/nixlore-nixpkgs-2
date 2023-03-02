From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] python310Packages.htseq: Normalize attribute, pname, dirname
Date: Thu, 02 Mar 2023 13:34:27 +0000
Message-ID: <219173.patch.2489cd9c2668@nixpkgs.nixlore.dev>
In-Reply-To: <219173@nixpkgs.nixlore.dev>
References: <219173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219173/commits/2489cd9c266849a72c42dc0a6fd1a751d647ff0b
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/HTSeq/default.nix          | 28 -------------------
 .../python-modules/htseq/default.nix          | 28 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 30 insertions(+), 29 deletions(-)
 delete mode 100644 pkgs/development/python-modules/HTSeq/default.nix
 create mode 100644 pkgs/development/python-modules/htseq/default.nix

diff --git a/pkgs/development/python-modules/HTSeq/default.nix b/pkgs/development/python-modules/HTSeq/default.nix
deleted file mode 100644
index 486f8a4556f5..000000000000
--- a/pkgs/development/python-modules/HTSeq/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib, buildPythonPackage, fetchFromGitHub, cython, numpy, pysam, matplotlib, python, isPy27, isPy3k }:
-buildPythonPackage rec {
-  version = "0.12.4";
-  pname = "HTSeq";
-
-  src = fetchFromGitHub {
-    owner = "htseq";
-    repo = "htseq";
-    rev = "release_${version}";
-    sha256 = "0y7vh249sljqjnv81060w4xkdx6f1y5zdqkh38yk926x6v9riijm";
-  };
-
-  nativeBuildInputs = [ cython ];
-  propagatedBuildInputs = [ numpy pysam matplotlib ];
-
-  checkPhase = lib.optionalString isPy27 ''
-    ${python.interpreter} python2/test/test_general.py
-  '' + lib.optionalString isPy3k ''
-    ${python.interpreter} python3/test/test_general.py
-  '';
-
-  meta = with lib; {
-    homepage = "https://htseq.readthedocs.io/";
-    description = "A framework to work with high-throughput sequencing data";
-    maintainers = with maintainers; [ unode ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/development/python-modules/htseq/default.nix b/pkgs/development/python-modules/htseq/default.nix
new file mode 100644
index 000000000000..5c369d7f06a8
--- /dev/null
+++ b/pkgs/development/python-modules/htseq/default.nix
@@ -0,0 +1,28 @@
+{ lib, buildPythonPackage, fetchFromGitHub, cython, numpy, pysam, matplotlib, python, isPy27, isPy3k }:
+buildPythonPackage rec {
+  version = "0.12.4";
+  pname = "htseq";
+
+  src = fetchFromGitHub {
+    owner = "htseq";
+    repo = "htseq";
+    rev = "release_${version}";
+    sha256 = "0y7vh249sljqjnv81060w4xkdx6f1y5zdqkh38yk926x6v9riijm";
+  };
+
+  nativeBuildInputs = [ cython ];
+  propagatedBuildInputs = [ numpy pysam matplotlib ];
+
+  checkPhase = lib.optionalString isPy27 ''
+    ${python.interpreter} python2/test/test_general.py
+  '' + lib.optionalString isPy3k ''
+    ${python.interpreter} python3/test/test_general.py
+  '';
+
+  meta = with lib; {
+    homepage = "https://htseq.readthedocs.io/";
+    description = "A framework to work with high-throughput sequencing data";
+    maintainers = with maintainers; [ unode ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 3fa645de155b..b1c6a049c516 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -115,6 +115,7 @@ mapAliases ({
   hangups = throw "hangups was removed because Google Hangouts has been shut down"; # added 2023-02-13
   hbmqtt = throw "hbmqtt was removed because it is no longer maintained"; # added 2021-11-07
   hdlparse = throw "hdlparse has been removed, it was using setuptools 2to3 translation feature, which has been removed in setuptools 58"; # added 2022-01-18
+  HTSeq = htseq; # added 2023-02-19
   hyperkitty = throw "Please use pkgs.mailmanPackages.hyperkitty"; # added 2022-04-29
   IMAPClient = imapclient; # added 2021-10-28
   imdbpy = throw "imdbpy has been renamed to cinemagoer"; # added 2022-08-08
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7771d78fdc6b..fcf226fb1e42 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4420,7 +4420,7 @@ self: super: with self; {
 
   html-text = callPackage ../development/python-modules/html-text { };
 
-  HTSeq = callPackage ../development/python-modules/HTSeq { };
+  htseq = callPackage ../development/python-modules/htseq { };
 
   httmock = callPackage ../development/python-modules/httmock { };
 
