From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nslcd: pull in network-online.target
Date: Mon, 01 Jun 2020 19:35:32 +0000
Message-ID: <89323.patch.c1bbb61e1c2f@nixpkgs.nixlore.dev>
In-Reply-To: <89323@nixpkgs.nixlore.dev>
References: <89323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89323/commits/c1bbb61e1c2ff053a7023c07fa6efcce19a998b6
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/ldap.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/config/ldap.nix b/nixos/modules/config/ldap.nix
index b554f197dc4b..8c8c455eb613 100644
--- a/nixos/modules/config/ldap.nix
+++ b/nixos/modules/config/ldap.nix
@@ -257,6 +257,8 @@ in
     systemd.services = mkIf cfg.daemon.enable {
       nslcd = {
         wantedBy = [ "multi-user.target" ];
+        wants = [ "network-online.target" ];
+        after = [ "network-online.target" ];
 
         preStart = ''
           umask 0077
