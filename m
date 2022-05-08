From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] beets: don't use eval in checkPhase
Date: Sun, 08 May 2022 05:33:13 +0000
Message-ID: <172032.patch.efbb686d6a4f@nixpkgs.nixlore.dev>
In-Reply-To: <172032@nixpkgs.nixlore.dev>
References: <172032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172032/commits/efbb686d6a4f695c4248c23f5584112aae954b86
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/beets/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/audio/beets/common.nix b/pkgs/tools/audio/beets/common.nix
index afd10f92c83c..d3b37ec499eb 100644
--- a/pkgs/tools/audio/beets/common.nix
+++ b/pkgs/tools/audio/beets/common.nix
@@ -131,7 +131,7 @@ python3Packages.buildPythonApplication rec {
       fi
     done
 
-    eval "python $args"
+    python $args
 
     runHook postCheck
   '';
