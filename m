From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grist-core: pass every yarnInstallFlags element to yarn install
Date: Sun, 13 Dec 2026 05:03:04 +0000
Message-ID: <601686.patch.1c60a296f6bd@nixpkgs.nixlore.dev>
In-Reply-To: <601686@nixpkgs.nixlore.dev>
References: <601686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601686/commits/1c60a296f6bd20a44a22219da20b75689af70591
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grist-core/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grist-core/package.nix b/pkgs/by-name/gr/grist-core/package.nix
index a11fc71ac9b6..7a3521524179 100644
--- a/pkgs/by-name/gr/grist-core/package.nix
+++ b/pkgs/by-name/gr/grist-core/package.nix
@@ -165,7 +165,7 @@ stdenv.mkDerivation (
       yarn config --offline set yarn-offline-mirror ${enterprise.offlineCache}
       fixup-yarn-lock yarn.lock
 
-      yarn install $yarnInstallFlags \
+      yarn install "''${yarnInstallFlags[@]}" \
         --production=false
 
       patchShebangs node_modules
@@ -185,7 +185,7 @@ stdenv.mkDerivation (
 
     postBuild = ''
       rm -r ./node_modules
-      yarn install $yarnInstallFlags \
+      yarn install "''${yarnInstallFlags[@]}" \
         --production=true
     '';
 
