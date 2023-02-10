From: "Flakebi" <flakebi@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] powerdns-admin: Fix with flask-migrate 4+
Date: Fri, 10 Feb 2023 22:08:26 +0000
Message-ID: <215738.patch.aaf4cffd8caf@nixpkgs.nixlore.dev>
In-Reply-To: <215738@nixpkgs.nixlore.dev>
References: <215738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215738/commits/aaf4cffd8caf22f63defe8839506de6fe3015c44
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the powerdns-admin test.
---
 pkgs/applications/networking/powerdns-admin/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/powerdns-admin/default.nix b/pkgs/applications/networking/powerdns-admin/default.nix
index fe0112a4aaef..4f69feb8dece 100644
--- a/pkgs/applications/networking/powerdns-admin/default.nix
+++ b/pkgs/applications/networking/powerdns-admin/default.nix
@@ -82,6 +82,8 @@ in stdenv.mkDerivation rec {
   postPatch = ''
     rm -r powerdnsadmin/static powerdnsadmin/assets.py
     sed -i "s/id:/'id':/" migrations/versions/787bdba9e147_init_db.py
+    # Fix with Flask-Migrate 4: https://github.com/PowerDNS-Admin/PowerDNS-Admin/issues/1376
+    substituteInPlace migrations/env.py --replace "render_as_batch=config.get_main_option('sqlalchemy.url').startswith('sqlite:')," ""
   '';
 
   installPhase = ''
