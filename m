From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pika-backup: set meta.platforms
Date: Thu, 24 Mar 2022 08:43:19 +0000
Message-ID: <165580.patch.eff2f9e5284d@nixpkgs.nixlore.dev>
In-Reply-To: <165580@nixpkgs.nixlore.dev>
References: <165580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165580/commits/eff2f9e5284d0b8374eb79c677913818d24e8764
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zbus is linux-specific in 1.9.1 so we restrict the platforms.
---
 pkgs/applications/backup/pika-backup/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/backup/pika-backup/default.nix b/pkgs/applications/backup/pika-backup/default.nix
index 251470a27d8b..604456c6583a 100644
--- a/pkgs/applications/backup/pika-backup/default.nix
+++ b/pkgs/applications/backup/pika-backup/default.nix
@@ -81,5 +81,6 @@ stdenv.mkDerivation rec {
     changelog = "https://gitlab.gnome.org/World/pika-backup/-/blob/v${version}/CHANGELOG.md";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ dotlambda ];
+    platforms = platforms.linux;
   };
 }
