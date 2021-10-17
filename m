From: "Wei Tang" <wei@that.world>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mailman: use separate virtualHosts
Date: Sun, 17 Oct 2021 15:15:41 +0000
Message-ID: <142005.patch.a62c5f34356f@nixpkgs.nixlore.dev>
In-Reply-To: <142005@nixpkgs.nixlore.dev>
References: <142005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142005/commits/a62c5f34356fcbbec9b02f54ed655d06cc9634c2
X-GitHub-Login: sorpaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/mailman.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/mail/mailman.nix b/nixos/modules/services/mail/mailman.nix
index 0c9b38b44b24..263f3b159d25 100644
--- a/nixos/modules/services/mail/mailman.nix
+++ b/nixos/modules/services/mail/mailman.nix
@@ -277,13 +277,12 @@ in {
 
     services.nginx = mkIf cfg.serve.enable {
       enable = mkDefault true;
-      virtualHosts."${lib.head cfg.webHosts}" = {
-        serverAliases = cfg.webHosts;
+      virtualHosts = lib.genAttrs cfg.webHosts (webHost: {
         locations = {
           "/".extraConfig = "uwsgi_pass unix:/run/mailman-web.socket;";
           "/static/".alias = webSettings.STATIC_ROOT + "/";
         };
-      };
+      });
     };
 
     environment.systemPackages = [ (pkgs.buildEnv {
