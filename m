From: "god464" <god464@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] test
Date: Sun, 10 Sep 2023 10:10:58 +0000
Message-ID: <254367.patch.67c52a823fbd@nixpkgs.nixlore.dev>
In-Reply-To: <254367@nixpkgs.nixlore.dev>
References: <254367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254367/commits/67c52a823fbd6779678beb40baacf9c9272eb14c
X-GitHub-Login: god464
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/standard/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/standard/default.nix b/pkgs/development/tools/standard/default.nix
index a20baecc0179..d5609f1bc34b 100644
--- a/pkgs/development/tools/standard/default.nix
+++ b/pkgs/development/tools/standard/default.nix
@@ -11,7 +11,15 @@ buildNpmPackage rec {
     hash = "sha256-paLvnwXOeTC4SSc+j/LhMLd4j8FgRa1QzGg6bxtlvTs=";
   };
 
-  npmDepsHash = "sha256-qYP82/A4Dledo7vCMDgJ6VbZTa4d4qzAM31tBrsC2o4=";
+  npmDepsHash = "sha256-Bfyu2XeJwbBiIevuNKSdeg7SO5j3Typgb+bIHZJSi7k=";
+
+  makeCacheWritable = true;
+
+  prePatch = ''
+    cp ${./package-lock.json} ./package-lock.json
+  '';
+
+  npmFlags = [ "--legacy-peer-deps" ];
 
   meta = with lib; {
     description = "JavaScript Style Guide, with linter & automatic code fixer";
