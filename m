From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python*Packages.unittest2: mark as disabled for python310 and onwards
Date: Mon, 10 Jan 2022 08:39:33 +0000
Message-ID: <154264.patch.0cf9c3919acb@nixpkgs.nixlore.dev>
In-Reply-To: <154264@nixpkgs.nixlore.dev>
References: <154264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154264/commits/0cf9c3919acbfa4d7eb57e716fca2b821368d78d
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/unittest2/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/unittest2/default.nix b/pkgs/development/python-modules/unittest2/default.nix
index ae8cab53b0c5..9e1ee4e3382d 100644
--- a/pkgs/development/python-modules/unittest2/default.nix
+++ b/pkgs/development/python-modules/unittest2/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, pythonOlder
 , six
 , traceback2
 }:
@@ -9,6 +10,12 @@ buildPythonPackage rec {
   version = "1.1.0";
   pname = "unittest2";
 
+  # unittest2 has not been updated since 2015 and is no longer supported on
+  # Python 3.10. `unittest2` is a compatability package between Python 2 and 3,
+  # but it's relevance is dwinding as `python2Packages` is getting phased out
+  # anyhow.
+  disabled = !(pythonOlder "3.10");
+
   src = fetchPypi {
     inherit pname version;
     sha256 = "0y855kmx7a8rnf81d3lh5lyxai1908xjp0laf4glwa4c8472m212";
