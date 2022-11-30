From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/netbox: set path of dynamic content
Date: Wed, 30 Nov 2022 10:41:56 +0000
Message-ID: <203734.patch.a87945c20bb3@nixpkgs.nixlore.dev>
In-Reply-To: <203734@nixpkgs.nixlore.dev>
References: <203734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203734/commits/a87945c20bb3c24a137740a4426ff7374df7dc29
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default this paths are set in the Nix store, and so no media,
reports, or scripts could be added / modified

(cherry picked from commit ea64282eb9b995675a768ddbcbb5a136a989ce95)
---
 nixos/modules/services/web-apps/netbox.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/web-apps/netbox.nix b/nixos/modules/services/web-apps/netbox.nix
index f09a8dfc5b21..7ae2d89adc47 100644
--- a/nixos/modules/services/web-apps/netbox.nix
+++ b/nixos/modules/services/web-apps/netbox.nix
@@ -9,6 +9,10 @@ let
     name = "configuration.py";
     text = ''
       STATIC_ROOT = '${staticDir}'
+      MEDIA_ROOT = '${cfg.dataDir}/media'
+      REPORTS_ROOT = '${cfg.dataDir}/reports'
+      SCRIPTS_ROOT = '${cfg.dataDir}/scripts'
+
       ALLOWED_HOSTS = ['*']
       DATABASE = {
         'NAME': 'netbox',
