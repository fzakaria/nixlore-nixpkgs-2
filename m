From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.protobuf: remove dev output
Date: Sun, 30 Apr 2023 16:55:01 +0000
Message-ID: <229148.patch.bf02d717b596@nixpkgs.nixlore.dev>
In-Reply-To: <229148@nixpkgs.nixlore.dev>
References: <229148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229148/commits/bf02d717b59667cb7abc9c4a1c279ccdcd33c99a
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently some things don't handle Python packages with dev outputs correctly.
This will fix those packages but will cause build-platform contamination for
cross-compiled packages that use protobuf (due to propagatedNativeBuildInputs).
---
 pkgs/development/python-modules/protobuf/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/protobuf/default.nix b/pkgs/development/python-modules/protobuf/default.nix
index 68177357ca6d..8df8bb7c4a7d 100644
--- a/pkgs/development/python-modules/protobuf/default.nix
+++ b/pkgs/development/python-modules/protobuf/default.nix
@@ -41,8 +41,6 @@ buildPythonPackage {
     fi
   '';
 
-  outputs = [ "out" "dev" ];
-
   buildInputs = [ protobuf ];
 
   propagatedNativeBuildInputs = [
