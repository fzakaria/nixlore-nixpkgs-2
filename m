From: "Thibault Gagnaux" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] colima: fix dynamic version
Date: Wed, 29 Jun 2022 06:23:07 +0000
Message-ID: <179522.patch.570765853c97@nixpkgs.nixlore.dev>
In-Reply-To: <179522@nixpkgs.nixlore.dev>
References: <179522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179522/commits/570765853c977793651d67cdd6afb0f7136f2313
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/colima/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
index 68c7d8abd5a9..dbe81b7122ac 100644
--- a/pkgs/applications/virtualization/colima/default.nix
+++ b/pkgs/applications/virtualization/colima/default.nix
@@ -31,7 +31,7 @@ buildGo118Module rec {
 
   buildPhase = ''
     runHook preBuild
-    make build VERSION=0.4.2 REVISION=$(git rev-parse --short HEAD)
+    make build VERSION=${version} REVISION=$(git rev-parse --short HEAD)
     runHook postBuild
   '';
 
