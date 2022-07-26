From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/i18n: add en_US.UTF-8 to default locales
Date: Tue, 26 Jul 2022 12:50:17 +0000
Message-ID: <182971.patch.7206899cbf44@nixpkgs.nixlore.dev>
In-Reply-To: <182971@nixpkgs.nixlore.dev>
References: <182971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182971/commits/7206899cbf446efd7bd29bfe31e8f32f5d636706
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #182798
---
 nixos/modules/config/i18n.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/config/i18n.nix b/nixos/modules/config/i18n.nix
index cdf5c661e5e9..b78e67848853 100644
--- a/nixos/modules/config/i18n.nix
+++ b/nixos/modules/config/i18n.nix
@@ -57,6 +57,7 @@ with lib;
           (builtins.map (l: (replaceStrings [ "utf8" "utf-8" "UTF8" ] [ "UTF-8" "UTF-8" "UTF-8" ] l) + "/UTF-8") (
             [
               "C.UTF-8"
+              "en_US.UTF-8"
               config.i18n.defaultLocale
             ] ++ (attrValues (filterAttrs (n: v: n != "LANGUAGE") config.i18n.extraLocaleSettings))
           ));
