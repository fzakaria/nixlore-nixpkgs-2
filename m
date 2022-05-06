From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/pleroma: disable erlang distributed features by default
Date: Fri, 06 May 2022 19:39:00 +0000
Message-ID: <171853.patch.4621d1290074@nixpkgs.nixlore.dev>
In-Reply-To: <171853@nixpkgs.nixlore.dev>
References: <171853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171853/commits/4621d129007448f7154df2a9c27c1e70a1766cc4
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/pleroma.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/networking/pleroma.nix b/nixos/modules/services/networking/pleroma.nix
index 9b8382392c0a..427b5626fba0 100644
--- a/nixos/modules/services/networking/pleroma.nix
+++ b/nixos/modules/services/networking/pleroma.nix
@@ -100,7 +100,9 @@ in {
       after = [ "network-online.target" "postgresql.service" ];
       wantedBy = [ "multi-user.target" ];
       restartTriggers = [ config.environment.etc."/pleroma/config.exs".source ];
-      environment.RELEASE_COOKIE = "/var/lib/pleroma/.cookie";
+      # Don't bind a port for distribution features and don't start epmd
+      # If not set up very carefully these can be a security risk
+      environment.RELEASE_DISTRIBUTION = "none";
       serviceConfig = {
         User = cfg.user;
         Group = cfg.group;
@@ -118,11 +120,6 @@ in {
         # Better be safe than sorry migration-wise.
         ExecStartPre =
           let preScript = pkgs.writers.writeBashBin "pleromaStartPre" ''
-            if [ ! -f /var/lib/pleroma/.cookie ]
-            then
-              echo "Creating cookie file"
-              dd if=/dev/urandom bs=1 count=16 | hexdump -e '16/1 "%02x"' > /var/lib/pleroma/.cookie
-            fi
             ${cfg.package}/bin/pleroma_ctl migrate
           '';
           in "${preScript}/bin/pleromaStartPre";
