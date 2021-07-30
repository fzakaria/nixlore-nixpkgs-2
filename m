From: "Julio Tain Sueiras" <juliosueiras@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] Fixed the ref issue due to changes to cfg.package
Date: Fri, 30 Jul 2021 15:26:02 +0000
Message-ID: <132082.patch.410cd54b49ed@nixpkgs.nixlore.dev>
In-Reply-To: <132082@nixpkgs.nixlore.dev>
References: <132082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132082/commits/410cd54b49eddd4d23648d6fcdf1a981c5fb282a
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nordvpn.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
index 50413a5c86b8..d2fae9fddc25 100644
--- a/nixos/modules/services/networking/nordvpn.nix
+++ b/nixos/modules/services/networking/nordvpn.nix
@@ -72,7 +72,7 @@ in {
 
       # NOTE: the preStart process is needed to provide RSA key and server list for the nordvpn daemon
       preStart = ''
-        ${pkgs.xorg.lndir}/bin/lndir ${cfg.package}/var/lib/nordvpn /var/lib/nordvpn
+        ${pkgs.xorg.lndir}/bin/lndir ${package}/var/lib/nordvpn /var/lib/nordvpn
       '';
 
       serviceConfig = {
@@ -86,7 +86,7 @@ in {
       after = [ "nordvpnd.service" ];
 
       path = [
-        cfg.package
+        package
       ];
 
       script = ''
