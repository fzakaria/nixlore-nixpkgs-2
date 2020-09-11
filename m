From: "Mark K Gardner" <mkg@vt.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pytricia: unstable-2019-01-16 -> 1.0.2
Date: Fri, 11 Sep 2020 18:42:34 +0000
Message-ID: <97796.patch.d686ba754268@nixpkgs.nixlore.dev>
In-Reply-To: <97796@nixpkgs.nixlore.dev>
References: <97796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97796/commits/d686ba754268c715f57bc340e798a63daab8b0da
X-GitHub-Login: mkgvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2009.xml     |  5 +++++
 .../python-modules/pytricia/default.nix        | 18 ++++++++----------
 2 files changed, 13 insertions(+), 10 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
index 7020bb70c57d..2957c86dec92 100644
--- a/nixos/doc/manual/release-notes/rl-2009.xml
+++ b/nixos/doc/manual/release-notes/rl-2009.xml
@@ -52,6 +52,11 @@
      Python 3 now defaults to Python 3.8 instead of 3.7.
     </para>
    </listitem>
+   <listitem>
+    <para>
+     Python package pytricia upgraded to 1.0.2.
+    </para>
+   </listitem>
    <listitem>
     <para>
      Two new options, <link linkend="opt-services.openssh.authorizedKeysCommand">authorizedKeysCommand</link>
diff --git a/pkgs/development/python-modules/pytricia/default.nix b/pkgs/development/python-modules/pytricia/default.nix
index 80e95fb60507..c3c86cbacdb1 100644
--- a/pkgs/development/python-modules/pytricia/default.nix
+++ b/pkgs/development/python-modules/pytricia/default.nix
@@ -1,21 +1,19 @@
-{ stdenv
+{ lib
 , buildPythonPackage
-, fetchFromGitHub
+, fetchPypi
 }:
 
 buildPythonPackage rec {
   pname = "pytricia";
-  version = "unstable-2019-01-16";
+  version = "1.0.2";
 
-  src = fetchFromGitHub {
-    owner = "jsommers";
-    repo = pname;
-    rev = "4ba88f68c3125f789ca8cd1cfae156e1464bde87";
-    sha256 = "0qp5774xkm700g35k5c76pck8pdzqlyzbaqgrz76a1yh67s2ri8h";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "05cvq7r3mv7xq72ziwr3vl8s4a6246vdhmhs39jvg8amrvyhlv3z";
   };
 
-  meta = with stdenv.lib; {
-    description = "A library for fast IP address lookup in Python";
+  meta = with lib; {
+    description = "An efficient IP address storage and lookup module for Python";
     homepage = "https://github.com/jsommers/pytricia";
     license = with licenses; [ lgpl3Plus ];
     maintainers = with maintainers; [ mkg ];
