From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/21] gogdl: apply upstream PR patch for timeouts issue
Date: Wed, 16 Aug 2023 18:05:53 +0000
Message-ID: <249584.patch.4523c65f9509@nixpkgs.nixlore.dev>
In-Reply-To: <249584@nixpkgs.nixlore.dev>
References: <249584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249584/commits/4523c65f95093a267ffe545a4be67a0d8773e0d5
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/gogdl/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/games/gogdl/default.nix b/pkgs/games/gogdl/default.nix
index 97bce673a80f..a6b41e7bd645 100644
--- a/pkgs/games/gogdl/default.nix
+++ b/pkgs/games/gogdl/default.nix
@@ -1,4 +1,5 @@
 { lib
+, fetchpatch
 , writeScript
 , buildPythonApplication
 , fetchFromGitHub
@@ -27,6 +28,13 @@ buildPythonApplication rec {
     requests
   ];
 
+  patches = [
+    (fetchpatch {
+      url = "https://patch-diff.githubusercontent.com/raw/Heroic-Games-Launcher/heroic-gogdl/pull/37.patch";
+      hash = "sha256-oZLetPoWzsEDrL0Bh89HB4hTn70FTh8aXj9mKGr4Dqw=";
+    })
+  ];
+
   pythonImportsCheck = [ "gogdl" ];
 
   meta = with lib; {
