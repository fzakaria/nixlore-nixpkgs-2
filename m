From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] genmap: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 10:05:56 +0000
Message-ID: <601769.patch.f7b3e1faf1e4@nixpkgs.nixlore.dev>
In-Reply-To: <601769@nixpkgs.nixlore.dev>
References: <601769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601769/commits/f7b3e1faf1e4a3c0a7b24e8bba88bdb740ae206f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/genmap/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ge/genmap/package.nix b/pkgs/by-name/ge/genmap/package.nix
index 91c157319401..11f7704644c8 100644
--- a/pkgs/by-name/ge/genmap/package.nix
+++ b/pkgs/by-name/ge/genmap/package.nix
@@ -19,14 +19,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-7sIKBRMNzyCrZ/c2nXkknb6a5YsXe6DRE2IFhp6AviY=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ cmake ];
 
   doCheck = true;
   patches = [ ./gtest.patch ];
-  nativeCheckInputs = [
-    gtest
-    which
-  ];
+  checkInputs = [ gtest ];
+  nativeCheckInputs = [ which ];
   preCheck = "make genmap_algo_test";
 
   # disable benchmarks
