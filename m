From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pleroma: fix create release cookie
Date: Tue, 19 Jul 2022 07:49:17 +0000
Message-ID: <182063.patch.d04316b21fd6@nixpkgs.nixlore.dev>
In-Reply-To: <182063@nixpkgs.nixlore.dev>
References: <182063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182063/commits/d04316b21fd6cb5eba4cb64bcd19e201ff747952
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/pleroma.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/pleroma.nix b/nixos/modules/services/networking/pleroma.nix
index 9b8382392c0a..95c10fa8e0a8 100644
--- a/nixos/modules/services/networking/pleroma.nix
+++ b/nixos/modules/services/networking/pleroma.nix
@@ -101,6 +101,7 @@ in {
       wantedBy = [ "multi-user.target" ];
       restartTriggers = [ config.environment.etc."/pleroma/config.exs".source ];
       environment.RELEASE_COOKIE = "/var/lib/pleroma/.cookie";
+      path = [ pkgs.util-linux pkgs.gawk ];
       serviceConfig = {
         User = cfg.user;
         Group = cfg.group;
@@ -121,7 +122,7 @@ in {
             if [ ! -f /var/lib/pleroma/.cookie ]
             then
               echo "Creating cookie file"
-              dd if=/dev/urandom bs=1 count=16 | hexdump -e '16/1 "%02x"' > /var/lib/pleroma/.cookie
+              dd if=/dev/urandom bs=1 count=16 2> /dev/null | hexdump -e '16/1 "%02x"' > /var/lib/pleroma/.cookie
             fi
             ${cfg.package}/bin/pleroma_ctl migrate
           '';
