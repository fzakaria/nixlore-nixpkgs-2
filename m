From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] python3.pkgs.cmdline: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:50 +0000
Message-ID: <150251.patch.95729f07b996@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/95729f07b996e8e0310edb9ff99fa6f846d379b9
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/cmdline/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cmdline/default.nix b/pkgs/development/python-modules/cmdline/default.nix
index 71273ed1a226..bd2039f9ae09 100644
--- a/pkgs/development/python-modules/cmdline/default.nix
+++ b/pkgs/development/python-modules/cmdline/default.nix
@@ -1,12 +1,14 @@
-{ lib, buildPythonPackage, fetchPypi, pyyaml }:
+{ lib, buildPythonPackage, fetchFromGitHub, pyyaml }:
 
 buildPythonPackage rec {
   pname = "cmdline";
   version = "0.2.0";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "7cf6af53549892b2218c2f56a199dff54a733be5c5515c0fd626812070b0a86a";
+  src = fetchFromGitHub {
+     owner = "rca";
+     repo = "cmdline";
+     rev = "0.2.0";
+     sha256 = "1jda3hp3hdlzxk4p1z6g0x52pbf0w66llakddcn9874g8nsh4v65";
   };
 
   # No tests, https://github.com/rca/cmdline/issues/1
