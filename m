From: "Ilya Fedin" <fedin-ilja2010@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/i18n: replace glibcLocales through all the system
Date: Sat, 19 Mar 2022 06:20:11 +0000
Message-ID: <164826.patch.306b6ff77eeb@nixpkgs.nixlore.dev>
In-Reply-To: <164826@nixpkgs.nixlore.dev>
References: <164826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164826/commits/306b6ff77eebb69bafdc6a11b348395f3b0e279e
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a lot of packages that depend on glibcLocales and bring it as a dependency making the system have two locales packages if supportedLocales is set.
---
 nixos/modules/config/i18n.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/config/i18n.nix b/nixos/modules/config/i18n.nix
index 5b8d5b214496..73ccf97aec55 100644
--- a/nixos/modules/config/i18n.nix
+++ b/nixos/modules/config/i18n.nix
@@ -93,5 +93,10 @@ with lib;
         ${concatStringsSep "\n" (mapAttrsToList (n: v: "${n}=${v}") config.i18n.extraLocaleSettings)}
       '';
 
+    system.replaceRuntimeDependencies = singleton {
+      original = pkgs.glibcLocales;
+      replacement = config.i18n.glibcLocales;
+    };
+
   };
 }
