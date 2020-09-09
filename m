From: "Sirio Balmelli" <sirio@b-ad.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.google_resumable_media: v0.7.1 -> v1.0.0
Date: Wed, 09 Sep 2020 11:06:49 +0000
Message-ID: <97529.patch.7f5bb1dd5963@nixpkgs.nixlore.dev>
In-Reply-To: <97529@nixpkgs.nixlore.dev>
References: <97529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97529/commits/7f5bb1dd5963e958f7b5513f08d766f73238c764
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add new google_crc32c dependency.

Signed-off-by: Sirio Balmelli <sirio@b-ad.ch>
---
 .../python-modules/google_resumable_media/default.nix      | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/google_resumable_media/default.nix b/pkgs/development/python-modules/google_resumable_media/default.nix
index ac8a111b3e76..41555f230575 100644
--- a/pkgs/development/python-modules/google_resumable_media/default.nix
+++ b/pkgs/development/python-modules/google_resumable_media/default.nix
@@ -1,6 +1,7 @@
 { stdenv
 , buildPythonPackage
 , fetchPypi
+, google_crc32c
 , six
 , requests
 , setuptools
@@ -10,15 +11,15 @@
 
 buildPythonPackage rec {
   pname = "google-resumable-media";
-  version = "0.7.1";
+  version = "1.0.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "57841f5e65fb285c01071f439724745b2549a72eb75e5fd979198eb518608ed0";
+    sha256 = "1wpw5r83jvxqzmhr8bnl17ff4fjl2wknr752kx90lj71mmmwqfhp";
   };
 
   checkInputs = [ pytest mock ];
-  propagatedBuildInputs = [ requests setuptools six ];
+  propagatedBuildInputs = [ google_crc32c requests setuptools six ];
 
   checkPhase = ''
     py.test tests/unit
