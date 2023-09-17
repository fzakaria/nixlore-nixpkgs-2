From: "honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pretendard: 1.3.6 -> 1.3.7, add `pretendard-gov`
Date: Sun, 17 Sep 2023 11:38:46 +0000
Message-ID: <255655.patch.af6d981b33d2@nixpkgs.nixlore.dev>
In-Reply-To: <255655@nixpkgs.nixlore.dev>
References: <255655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255655/commits/af6d981b33d2502603c681c650d76af508e44ce5
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/pretendard/default.nix | 14 ++++++++++----
 pkgs/top-level/all-packages.nix        |  1 +
 2 files changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/data/fonts/pretendard/default.nix b/pkgs/data/fonts/pretendard/default.nix
index 1410cc8957f7..7d902660e291 100644
--- a/pkgs/data/fonts/pretendard/default.nix
+++ b/pkgs/data/fonts/pretendard/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenvNoCC, fetchzip }:
 
 let
-  version = "1.3.6";
+  version = "1.3.7";
 
   mkPretendard = { pname, typeface, hash }:
     stdenvNoCC.mkDerivation {
@@ -35,18 +35,24 @@ in
   pretendard = mkPretendard {
     pname = "pretendard";
     typeface = "Pretendard";
-    hash = "sha256-L0dF6JEOpREb9P+S8ZF9Sfa2PdtOnLp9SCBD1613PYc=";
+    hash = "sha256-p5yu0EcLp8dnj9aeQqAVL7jLD0eu/Er47D8NP8GqulY=";
+  };
+
+  pretendard-gov = mkPretendard {
+    pname = "pretendard-gov";
+    typeface = "PretendardGOV";
+    hash = "sha256-gXI1S+zOKaM25OgMS0yYOrXuTxzLiIxp0dnB5lhtzyA=";
   };
 
   pretendard-jp = mkPretendard {
     pname = "pretendard-jp";
     typeface = "PretendardJP";
-    hash = "sha256-WylqlVx9b0Qt/DNwPpZrhaPrZSABrDGG1b/UdrjrEMI=";
+    hash = "sha256-QM0Dd+Jh+K+uJB3nJXCkwoR8p/aNW5CpjlM81VR61Lc=";
   };
 
   pretendard-std = mkPretendard {
     pname = "pretendard-std";
     typeface = "PretendardStd";
-    hash = "sha256-Xrh41NlXgFu4zkkfRky0lx630ndjH+BcciH9GQnUOhc=";
+    hash = "sha256-UH4xgjf0blDX1djg0SC5sgpz3gTq1MsPoYOkYjJi+tI=";
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4674f60ea5f9..9cb9c95472f6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30217,6 +30217,7 @@ with pkgs;
 
   inherit (callPackages ../data/fonts/pretendard { })
     pretendard
+    pretendard-gov
     pretendard-jp
     pretendard-std;
 
