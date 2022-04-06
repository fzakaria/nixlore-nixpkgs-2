From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-rr: fix 'list-git-tags' call
Date: Wed, 06 Apr 2022 22:41:56 +0000
Message-ID: <167603.patch.d183232545ae@nixpkgs.nixlore.dev>
In-Reply-To: <167603@nixpkgs.nixlore.dev>
References: <167603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167603/commits/d183232545ae53c1ca3de4dfd016c0cb0b4ba84a
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use list-git-tags with no arguments; fixes:

,----
| ...-common-updater-scripts/bin/.list-git-tags-wrapped: unknown option ‘https://github.com/danielzfranklin/cargo-rr’'
`----

Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
---
 pkgs/development/tools/rust/cargo-rr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/rust/cargo-rr/default.nix b/pkgs/development/tools/rust/cargo-rr/default.nix
index f2099a855ccb..2f0416a8364e 100644
--- a/pkgs/development/tools/rust/cargo-rr/default.nix
+++ b/pkgs/development/tools/rust/cargo-rr/default.nix
@@ -23,7 +23,7 @@ rustPlatform.buildRustPackage rec {
   passthru = {
     updateScript = genericUpdater {
       inherit pname version;
-      versionLister = "${common-updater-scripts}/bin/list-git-tags ${src.meta.homepage}";
+      versionLister = "${common-updater-scripts}/bin/list-git-tags";
     };
   };
 
