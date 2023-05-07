From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] [wip] pkgs/stdenv/generic/check-meta.nix: add categories to metaTypes
Date: Sun, 07 May 2023 03:40:14 +0000
Message-ID: <230439.patch.0eb0a48455cd@nixpkgs.nixlore.dev>
In-Reply-To: <230439@nixpkgs.nixlore.dev>
References: <230439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230439/commits/0eb0a48455cd2855829a94b1ca6c29a29b92d8ca
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix                    | 2 +-
 pkgs/stdenv/generic/check-meta.nix | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/default.nix b/lib/default.nix
index 605ec7755952..d61b7c64f511 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -25,7 +25,7 @@ let
     customisation = callLibs ./customisation.nix;
     derivations = callLibs ./derivations.nix;
     maintainers = import ../maintainers/maintainer-list.nix;
-    categories =  import ../maintainers/categories-set.nix;
+    categories = callLibs ../maintainers/categories-set.nix;
     teams = callLibs ../maintainers/team-list.nix;
     meta = callLibs ./meta.nix;
     versions = callLibs ./versions.nix;
diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 63fd00d266e4..e0ee28b12d1e 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -269,6 +269,7 @@ let
       licenseType = either (attrsOf anything) str; # TODO disallow `str` licenses, use a module
     in either licenseType (listOf licenseType);
     sourceProvenance = listOf lib.types.attrs;
+    categories = listOf lib.types.attrs;
     maintainers = listOf (attrsOf anything); # TODO use the maintainer type from lib/tests/maintainer-module.nix
     priority = int;
     pkgConfigModules = listOf str;
