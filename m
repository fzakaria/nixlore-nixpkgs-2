From: "Mathnerd314" <mathnerd314.gph+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/customization: Set outputsToInstall for individual outputs to satisfy nix-env
Date: Wed, 04 May 2022 20:00:11 +0000
Message-ID: <171571.patch.62b4df3ab9e1@nixpkgs.nixlore.dev>
In-Reply-To: <171571@nixpkgs.nixlore.dev>
References: <171571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171571/commits/62b4df3ab9e1b73870d34d5534508015ff0f4959
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index cc9a9b1c55d0..e172dddfe514 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -200,6 +200,7 @@ rec {
           value = commonAttrs // {
             inherit (drv.${outputName}) type outputName;
             outputSpecified = true;
+            meta = drv.meta // { outputsToInstall = [ outputName ]; };
             drvPath = assert condition; drv.${outputName}.drvPath;
             outPath = assert condition; drv.${outputName}.outPath;
           };
