From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/98] Revert "python310Packages.aioesphomeapi: Propagate protobuf dev output"
Date: Tue, 02 May 2023 08:12:06 +0000
Message-ID: <229429.patch.b02988a87c25@nixpkgs.nixlore.dev>
In-Reply-To: <229429@nixpkgs.nixlore.dev>
References: <229429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229429/commits/b02988a87c25347c863b5d6f7cc3eb1e2fbc8031
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit d5edd07a01397450e9faebf6a68adb01330364fa.
The .dev output was removed in the parent commit.
---
 pkgs/development/python-modules/aioesphomeapi/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioesphomeapi/default.nix b/pkgs/development/python-modules/aioesphomeapi/default.nix
index d9f02f883e34..bee7cc393321 100644
--- a/pkgs/development/python-modules/aioesphomeapi/default.nix
+++ b/pkgs/development/python-modules/aioesphomeapi/default.nix
@@ -28,8 +28,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     async-timeout
     noiseprotocol
-    protobuf.out
-    protobuf.dev
+    protobuf
     zeroconf
   ];
 
