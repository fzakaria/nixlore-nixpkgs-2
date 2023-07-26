From: "Antoine Eiche" <lewo@gandi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/osquery: do not use the local database for osqueryi
Date: Wed, 26 Jul 2023 15:27:21 +0000
Message-ID: <245545.patch.8af1d49858d2@nixpkgs.nixlore.dev>
In-Reply-To: <245545@nixpkgs.nixlore.dev>
References: <245545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245545/commits/8af1d49858d2ccf504bc33d066ba047795d43093
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because the local database is used by the osquery deamon, running
osqueri fails with:

    IO error: While lock file: /var/lib/osquery/osquery.db/LOCK:    Resource temporarily unavailable
---
 nixos/modules/services/monitoring/osquery.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/osquery.nix b/nixos/modules/services/monitoring/osquery.nix
index 98524d0c700c..4f6c2557a641 100644
--- a/nixos/modules/services/monitoring/osquery.nix
+++ b/nixos/modules/services/monitoring/osquery.nix
@@ -21,7 +21,7 @@ let
   osqueryi = pkgs.runCommand "osqueryi" { nativeBuildInputs = [ pkgs.makeWrapper ]; } ''
     mkdir -p $out/bin
     makeWrapper ${pkgs.osquery}/bin/osqueryi $out/bin/osqueryi \
-      --add-flags "--flagfile ${flagfile}"
+      --add-flags "--flagfile ${flagfile} --disable-database"
   '';
 in
 {
