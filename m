From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.aioesphomeapi: Propagate protobuf dev output
Date: Fri, 28 Apr 2023 19:38:13 +0000
Message-ID: <228779.patch.d5edd07a0139@nixpkgs.nixlore.dev>
In-Reply-To: <228779@nixpkgs.nixlore.dev>
References: <228779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228779/commits/d5edd07a01397450e9faebf6a68adb01330364fa
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required for aioesphomeapi to be usable in makePythonPath.
---
 pkgs/development/python-modules/aioesphomeapi/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/aioesphomeapi/default.nix b/pkgs/development/python-modules/aioesphomeapi/default.nix
index bee7cc393321..d9f02f883e34 100644
--- a/pkgs/development/python-modules/aioesphomeapi/default.nix
+++ b/pkgs/development/python-modules/aioesphomeapi/default.nix
@@ -28,7 +28,8 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     async-timeout
     noiseprotocol
-    protobuf
+    protobuf.out
+    protobuf.dev
     zeroconf
   ];
 
