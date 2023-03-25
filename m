From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] visidata: 2.10.2 -> 2.11
Date: Sat, 25 Mar 2023 18:29:23 +0000
Message-ID: <223113.patch.86b34419483a@nixpkgs.nixlore.dev>
In-Reply-To: <223113@nixpkgs.nixlore.dev>
References: <223113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223113/commits/86b34419483aada7a964f5d79cba41aad332373d
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/visidata/default.nix | 74 +++++++++++++++------
 1 file changed, 55 insertions(+), 19 deletions(-)

diff --git a/pkgs/applications/misc/visidata/default.nix b/pkgs/applications/misc/visidata/default.nix
index 6e9909d38a1d..65fe488ee85f 100644
--- a/pkgs/applications/misc/visidata/default.nix
+++ b/pkgs/applications/misc/visidata/default.nix
@@ -2,25 +2,41 @@
 , lib
 , buildPythonApplication
 , fetchFromGitHub
-, python-dateutil
-, pandas
-, requests
-, lxml
-, openpyxl
-, xlrd
+# python requirements
+, beautifulsoup4
+, boto3
+, faker
+, fonttools
 , h5py
+, importlib-metadata
+, lxml
+, matplotlib
+, numpy
 , odfpy
+, openpyxl
+, pandas
+, pdfminer-six
+, praw
+, psutil
 , psycopg2
+, pyarrow
 , pyshp
-, fonttools
+, pypng
+, python-dateutil
 , pyyaml
-, pdfminer-six
-, vobject
+, requests
+, seaborn
+, setuptools
+, sh
 , tabulate
+, urllib3
+, vobject
 , wcwidth
+, xlrd
+, xlwt
 , zstandard
-, setuptools
-, importlib-metadata
+, zulip
+# other
 , git
 , withPcap ? true, dpkt, dnslib
 , withXclip ? stdenv.isLinux, xclip
@@ -29,13 +45,13 @@
 }:
 buildPythonApplication rec {
   pname = "visidata";
-  version = "2.10.2";
+  version = "2.11";
 
   src = fetchFromGitHub {
     owner = "saulpw";
     repo = "visidata";
     rev = "v${version}";
-    hash = "sha256-OKCrlUWHgbaLZJPVvs9lnw4cD27pRoO7F9oel1NzT6A=";
+    hash = "sha256-G/9paJFJsRfIxMJ2hbuVS7pxCfSUCK69DNV2DHi60qA=";
   };
 
   propagatedBuildInputs = [
@@ -47,11 +63,13 @@ buildPythonApplication rec {
     lxml
     openpyxl
     xlrd
+    xlwt
     h5py
     psycopg2
+    boto3
     pyshp
     #mapbox-vector-tile
-    #pypng
+    pypng
     fonttools
     #sas7bdat
     #xport
@@ -66,6 +84,22 @@ buildPythonApplication rec {
     wcwidth
     zstandard
     odfpy
+    urllib3
+    pyarrow
+    seaborn
+    matplotlib
+    sh
+    psutil
+    numpy
+
+    #requests_cache
+    beautifulsoup4
+
+    faker
+    praw
+    zulip
+    #pyairtable
+
     setuptools
     importlib-metadata
   ] ++ lib.optionals withPcap [ dpkt dnslib ]
@@ -81,14 +115,16 @@ buildPythonApplication rec {
   checkPhase = ''
     runHook preCheck
     # disable some tests which require access to the network
-    rm tests/load-http.vd            # http
-    rm tests/graph-cursor-nosave.vd  # http
-    rm tests/messenger-nosave.vd     # dns
+    rm -f tests/load-http.vd            # http
+    rm -f tests/graph-cursor-nosave.vd  # http
+    rm -f tests/messenger-nosave.vd     # dns
 
     # tests use git to compare outputs to references
     git init -b "test-reference"
-    git config user.name "nobody"; git config user.email "no@where"
-    git add .; git commit -m "test reference"
+    git config user.name "nobody"
+    git config user.email "no@where"
+    git add .
+    git commit -m "test reference"
 
     substituteInPlace dev/test.sh --replace "bin/vd" "$out/bin/vd"
     bash dev/test.sh
