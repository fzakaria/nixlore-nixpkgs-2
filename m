From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mpd2: 1.0.0 -> 2.0.1
Date: Sat, 19 Dec 2020 19:14:26 +0000
Message-ID: <107215.patch.b8780bdda242@nixpkgs.nixlore.dev>
In-Reply-To: <107215@nixpkgs.nixlore.dev>
References: <107215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107215/commits/b8780bdda24217b934c3f47af7e5d9b25f3c90ba
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requires Python>=3.6 as per https://github.com/Mic92/python-mpd2/releases/tag/v2.0.0
---
 pkgs/development/python-modules/mpd2/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mpd2/default.nix b/pkgs/development/python-modules/mpd2/default.nix
index 95ee5c5001ad..70925889a95e 100644
--- a/pkgs/development/python-modules/mpd2/default.nix
+++ b/pkgs/development/python-modules/mpd2/default.nix
@@ -1,5 +1,6 @@
 { stdenv
 , buildPythonPackage
+, pythonOlder
 , fetchPypi
 , python
 , mock
@@ -7,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "python-mpd2";
-  version = "1.0.0";
+  version = "2.0.1";
+  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    extension = "tar.bz2";
-    sha256 = "772fa6861273bb9f363a97987c2c45ca3965eb770570f1f02566efec9c89fc5f";
+    sha256 = "17l9k4hcs2zh8y67dpypa6niadz6q2n9fjy5c402mh09hv2kl4md";
   };
 
   buildInputs = [ mock ];
