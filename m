From: "Kerstin" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] nixos/weblate: use proper attribute to get site-packages path
Date: Fri, 22 Apr 2022 14:03:16 +0000
Message-ID: <169797.patch.811ccf7352dd@nixpkgs.nixlore.dev>
In-Reply-To: <169797@nixpkgs.nixlore.dev>
References: <169797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169797/commits/811ccf7352dd534502fe2b26d5f5a28ea9bf30a4
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jan Tojnar <jtojnar@gmail.com>
---
 nixos/modules/services/web-apps/weblate.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/weblate.nix b/nixos/modules/services/web-apps/weblate.nix
index a53034653c1a..dc578d6081ee 100644
--- a/nixos/modules/services/web-apps/weblate.nix
+++ b/nixos/modules/services/web-apps/weblate.nix
@@ -15,7 +15,7 @@ let
     # TODO disable this, shouldn't be enabled in production
     DEBUG = True
     DATA_DIR = "/var/lib/weblate"
-    STATIC_ROOT = "${pkgs.weblate}/lib/${pkgs.python3.libPrefix}/site-packages/weblate/static/"
+    STATIC_ROOT = "${pkgs.weblate}/${pkgs.python3.sitePackages}/weblate/static/"
     MEDIA_ROOT = "/var/lib/weblate/media"
 
     DATABASES = {
