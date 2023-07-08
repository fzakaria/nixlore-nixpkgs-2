From: "Joerie de Gram" <j.de.gram@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/i18n: correct defaultText for supportedLocales
Date: Sat, 08 Jul 2023 15:57:10 +0000
Message-ID: <242300.patch.e80fc93da4d9@nixpkgs.nixlore.dev>
In-Reply-To: <242300@nixpkgs.nixlore.dev>
References: <242300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242300/commits/e80fc93da4d9a5035d195ccf4ff80b8a1eeccf1e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1785fe6c01def91e5adfb3eb4460f96a9fe33f94)
---
 nixos/modules/config/i18n.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/config/i18n.nix b/nixos/modules/config/i18n.nix
index b1efc00773dc..b19d38091e75 100644
--- a/nixos/modules/config/i18n.nix
+++ b/nixos/modules/config/i18n.nix
@@ -66,6 +66,7 @@ with lib;
             (builtins.map (l: (replaceStrings [ "utf8" "utf-8" "UTF8" ] [ "UTF-8" "UTF-8" "UTF-8" ] l) + "/UTF-8") (
               [
                 "C.UTF-8"
+                "en_US.UTF-8"
                 config.i18n.defaultLocale
               ] ++ (attrValues (filterAttrs (n: v: n != "LANGUAGE") config.i18n.extraLocaleSettings))
             ))
