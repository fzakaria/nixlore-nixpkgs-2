From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/acme: renew certs one at a time
Date: Sun, 01 Nov 2020 19:45:47 +0000
Message-ID: <102387.patch.bb733eab8098@nixpkgs.nixlore.dev>
In-Reply-To: <102387@nixpkgs.nixlore.dev>
References: <102387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102387/commits/bb733eab8098bea2f78f916ce2ac5a38bf9e65cf
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/acme.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
index 5732620f2908..6b15d49d84bd 100644
--- a/nixos/modules/security/acme.nix
+++ b/nixos/modules/security/acme.nix
@@ -662,6 +662,7 @@ in {
       } // (mapAttrs' (cert: conf: nameValuePair "acme-selfsigned-${cert}" conf.selfsignService) certConfigs)));
 
       systemd.timers = mapAttrs' (cert: conf: nameValuePair "acme-${cert}" conf.renewTimer) certConfigs;
+      systemd.mutex.acme = map (cert: "acme-${cert}.service") (attrNames certConfigs);
 
       # .lego and .lego/accounts specified to fix any incorrect permissions
       systemd.tmpfiles.rules = [
