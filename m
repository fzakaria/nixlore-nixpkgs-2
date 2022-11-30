From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/netbox: set path of dynamic content
Date: Wed, 30 Nov 2022 13:07:49 +0000
Message-ID: <203744.patch.370e57f1ea8b@nixpkgs.nixlore.dev>
In-Reply-To: <203744@nixpkgs.nixlore.dev>
References: <203744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203744/commits/370e57f1ea8b7c6257464412960a5e653bdb95bb
X-GitHub-Login: minijackson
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
index a7d8bede74b4..0c201175dbd3 100644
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
