From: "milahu" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] Apply suggestions from code review
Date: Tue, 12 Oct 2021 20:34:15 +0000
Message-ID: <141409.patch.a16f2ff2a0c6@nixpkgs.nixlore.dev>
In-Reply-To: <141409@nixpkgs.nixlore.dev>
References: <141409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141409/commits/a16f2ff2a0c665202dbfb9381ef6fd1e80f95b8e
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/slugid/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/slugid/default.nix b/pkgs/development/python-modules/slugid/default.nix
index 70106eafc247..15c9756c3ec1 100644
--- a/pkgs/development/python-modules/slugid/default.nix
+++ b/pkgs/development/python-modules/slugid/default.nix
@@ -1,10 +1,9 @@
 { stdenv
 , lib
 , fetchFromGitHub
-, python3
 }:
 
-python3.pkgs.buildPythonPackage rec {
+buildPythonPackage rec {
   pname = "slugid";
   version = "2.0.0";
 
@@ -15,7 +14,7 @@ python3.pkgs.buildPythonPackage rec {
     sha256 = "McBxGRi8KqVhe2Xez5k4G67R5wBCCoh41dRsTKW4xMA=";
   };
 
-  propagatedBuildInputs = with python3.pkgs; [ tox twine ];
+  propagatedBuildInputs = [ tox twine ];
 
   meta = with lib; {
     description = "Compress UUIDs. a URL-safe base64 UUID encoder for generating 22 character slugs";
