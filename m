From: "Tom Hunger" <tehunger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zict: disable build for Python older than 3.6
Date: Wed, 09 Sep 2020 21:57:25 +0000
Message-ID: <97605.patch.3c9f61240f8d@nixpkgs.nixlore.dev>
In-Reply-To: <97605@nixpkgs.nixlore.dev>
References: <97605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97605/commits/3c9f61240f8dcf3c922bc3ad53cc581331072dcb
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer supported as of
https://github.com/dask/zict/commit/4d5e14dadba940235a59f7e5076653cf7d51d27d
---
 pkgs/development/python-modules/zict/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/zict/default.nix b/pkgs/development/python-modules/zict/default.nix
index 0aa379322ee6..c5629a6fb73f 100644
--- a/pkgs/development/python-modules/zict/default.nix
+++ b/pkgs/development/python-modules/zict/default.nix
@@ -1,5 +1,5 @@
 { stdenv, buildPythonPackage, fetchPypi
-, pytest, heapdict }:
+, pytest, heapdict, pythonOlder }:
 
 buildPythonPackage rec {
   pname = "zict";
@@ -10,6 +10,8 @@ buildPythonPackage rec {
     sha256 = "8e2969797627c8a663575c2fc6fcb53a05e37cdb83ee65f341fc6e0c3d0ced16";
   };
 
+  disabled = pythonOlder "3.6";
+
   buildInputs = [ pytest ];
   propagatedBuildInputs = [ heapdict ];
 
