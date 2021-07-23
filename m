From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] element-desktop: try to fix localization issues
Date: Fri, 23 Jul 2021 10:16:15 +0000
Message-ID: <131217.patch.b856b1954091@nixpkgs.nixlore.dev>
In-Reply-To: <131217@nixpkgs.nixlore.dev>
References: <131217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131217/commits/b856b195409121457e7c52ad8177dc73a15c423c
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know that the en_EN.json vs. en-us.json is a nasty hack, but I don't
really understand where this `en-us.json` is supposed to be coming from.
---
 .../networking/instant-messengers/element/element-desktop.nix  | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
index 18338fc07977..a45ead37efb2 100644
--- a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
+++ b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
@@ -29,6 +29,8 @@ in mkYarnPackage rec {
     export HOME=$(mktemp -d)
     pushd deps/element-desktop/
     npx tsc
+    yarn run i18n
+    node ./scripts/copy-res.js
     popd
     runHook postBuild
   '';
@@ -41,6 +43,7 @@ in mkYarnPackage rec {
     cp -r './deps/element-desktop/res/img' "$out/share/element"
     rm "$out/share/element/electron/node_modules"
     cp -r './node_modules' "$out/share/element/electron"
+    cp $out/share/element/electron/lib/i18n/strings/en_EN.json $out/share/element/electron/lib/i18n/strings/en-us.json
 
     # icons
     for icon in $out/share/element/electron/build/icons/*.png; do
