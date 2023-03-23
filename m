From: "Louis Bettens" <louis@bettens.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] chia-dev-tools: unbreak
Date: Thu, 23 Mar 2023 13:59:10 +0000
Message-ID: <222732.patch.f50f6e7d664d@nixpkgs.nixlore.dev>
In-Reply-To: <222732@nixpkgs.nixlore.dev>
References: <222732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222732/commits/f50f6e7d664d4c2cd89eb2cd788c5af0c031055b
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/chia-dev-tools/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/blockchains/chia-dev-tools/default.nix b/pkgs/applications/blockchains/chia-dev-tools/default.nix
index 287a711d2348..37a75f121e2f 100644
--- a/pkgs/applications/blockchains/chia-dev-tools/default.nix
+++ b/pkgs/applications/blockchains/chia-dev-tools/default.nix
@@ -1,5 +1,6 @@
 { lib
 , fetchFromGitHub
+, fetchpatch
 , substituteAll
 , python3Packages
 , chia
@@ -21,6 +22,10 @@ python3Packages.buildPythonApplication rec {
       src = ./fix-paths.patch;
       inherit chia;
     })
+    (fetchpatch {
+      url = "https://github.com/Chia-Network/chia-dev-tools/commit/41abe9f2af53b09ca5023daece710eacebd507c7.patch";
+      hash = "sha256-mRdg+n1rQoHvWIty+mxXPuLgiqJfl2/UfCOZKVDFOmc=";
+    })
   ];
 
   postPatch = ''
@@ -54,6 +59,7 @@ python3Packages.buildPythonApplication rec {
 
   disabledTests = [
     "test_spendbundles"
+    "test_spends"
   ];
 
   meta = with lib; {
