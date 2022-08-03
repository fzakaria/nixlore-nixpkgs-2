From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] uivonim: use electron.exec to run electron
Date: Wed, 03 Aug 2022 20:24:18 +0000
Message-ID: <185050.patch.a295a8eca52c@nixpkgs.nixlore.dev>
In-Reply-To: <185050@nixpkgs.nixlore.dev>
References: <185050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185050/commits/a295a8eca52ccd3cfdb8f8540ca54d7ea4ee65ea
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/uivonim/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/uivonim/default.nix b/pkgs/applications/editors/uivonim/default.nix
index 23d09cdc4ba3..f905765734d5 100644
--- a/pkgs/applications/editors/uivonim/default.nix
+++ b/pkgs/applications/editors/uivonim/default.nix
@@ -54,7 +54,7 @@ mkYarnPackage rec {
     # need to copy instead of symlink because
     # otherwise electron won't find the node_modules
     cp -ra ${build} $dir/build
-    makeWrapper ${electron}/bin/electron $out/bin/uivonim \
+    makeWrapper ${electron.exec} $out/bin/uivonim \
       --set NODE_ENV production \
       --add-flags $dir/build/main/main.js
   '';
