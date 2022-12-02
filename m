From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/system/dfrs/default.nix
Date: Fri, 02 Dec 2022 21:45:24 +0000
Message-ID: <204179.patch.276177598846@nixpkgs.nixlore.dev>
In-Reply-To: <204179@nixpkgs.nixlore.dev>
References: <204179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204179/commits/276177598846d4037c2c479d84ab16e409d9e2fb
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/dfrs/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/system/dfrs/default.nix b/pkgs/tools/system/dfrs/default.nix
index 5180953dc629..f9bbbd12388f 100644
--- a/pkgs/tools/system/dfrs/default.nix
+++ b/pkgs/tools/system/dfrs/default.nix
@@ -1,12 +1,9 @@
 { lib, fetchFromGitHub, rustPlatform }:
 
-let
+rustPlatform.buildRustPackage rec {
   pname = "dfrs";
   version = "0.0.7";
-in
-rustPlatform.buildRustPackage {
-  inherit pname;
-  inherit version;
+
   src = fetchFromGitHub {
     owner = "anthraxx";
     repo = pname;
