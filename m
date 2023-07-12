From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/19] makePkgconfigItem: use writeTextFile derivationArgs.installCheckPhase
Date: Wed, 12 Jul 2023 08:12:07 +0000
Message-ID: <243023.patch.f96417a8246b@nixpkgs.nixlore.dev>
In-Reply-To: <243023@nixpkgs.nixlore.dev>
References: <243023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243023/commits/f96417a8246bc810405ee9a5f3ae3083e29dd15f
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/make-pkgconfigitem/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/make-pkgconfigitem/default.nix b/pkgs/build-support/make-pkgconfigitem/default.nix
index d3bcabbb940f..451007a40bfa 100644
--- a/pkgs/build-support/make-pkgconfigitem/default.nix
+++ b/pkgs/build-support/make-pkgconfigitem/default.nix
@@ -65,5 +65,5 @@ writeTextFile {
   name = "${name}.pc";
   destination = "/lib/pkgconfig/${name}.pc";
   text = builtins.concatStringsSep "\n" content;
-  checkPhase = ''${buildPackages.pkg-config}/bin/${buildPackages.pkg-config.targetPrefix}pkg-config --validate "$target"'';
+  derivationArgs.Phase = ''${buildPackages.pkg-config}/bin/${buildPackages.pkg-config.targetPrefix}pkg-config --validate "$target"'';
 }
