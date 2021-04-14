From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.woob: disable on python2
Date: Wed, 14 Apr 2021 12:58:25 +0000
Message-ID: <119421.patch.d4dcbb280878@nixpkgs.nixlore.dev>
In-Reply-To: <119421@nixpkgs.nixlore.dev>
References: <119421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119421/commits/d4dcbb28087854f1bc847bbaa0cd3c2161c2f5fb
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The futures package was disabled for python3 and importing it causes an
eval error.
---
 pkgs/development/python-modules/woob/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/woob/default.nix b/pkgs/development/python-modules/woob/default.nix
index 15f2faa200ca..4794843a66d8 100644
--- a/pkgs/development/python-modules/woob/default.nix
+++ b/pkgs/development/python-modules/woob/default.nix
@@ -7,7 +7,6 @@
 , cssselect
 , dateutil
 , feedparser
-, futures
 , gdata
 , gnupg
 , google-api-python-client
@@ -30,6 +29,7 @@
 buildPythonPackage rec {
   pname = "woob";
   version = "3.0";
+  disabled = isPy27;
 
   src = fetchPypi {
     inherit pname version;
@@ -67,7 +67,7 @@ buildPythonPackage rec {
     simplejson
     termcolor
     unidecode
-  ] ++ lib.optionals isPy27 [ futures ];
+  ];
 
   checkPhase = ''
     nosetests
