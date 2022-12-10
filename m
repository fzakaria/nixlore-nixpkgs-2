From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] python3Packages.mailman-fix: drop isPy36 reference
Date: Sat, 10 Dec 2022 09:52:37 +0000
Message-ID: <205430.patch.8d9ba3f12179@nixpkgs.nixlore.dev>
In-Reply-To: <205430@nixpkgs.nixlore.dev>
References: <205430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205430/commits/8d9ba3f121793977416e06a90ee95f86cb760e98
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python 3.6 was dropped a while ago.
---
 pkgs/development/python-modules/mailcap-fix/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mailcap-fix/default.nix b/pkgs/development/python-modules/mailcap-fix/default.nix
index da735d9d048d..3d644bec3a93 100644
--- a/pkgs/development/python-modules/mailcap-fix/default.nix
+++ b/pkgs/development/python-modules/mailcap-fix/default.nix
@@ -1,13 +1,12 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, isPy36
 }:
 
 buildPythonPackage rec {
   pname = "mailcap-fix";
   version = "1.0.1";
-  disabled = isPy36; # this fix is merged into python 3.6
+  format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
