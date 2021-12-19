From: "Sergey Ivanov" <ivanovs-4@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnunet: fix systemd service config
Date: Sun, 19 Dec 2021 05:21:45 +0000
Message-ID: <151269.patch.edfeebd14a25@nixpkgs.nixlore.dev>
In-Reply-To: <151269@nixpkgs.nixlore.dev>
References: <151269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151269/commits/edfeebd14a25672201f864066400ef1afba343f1
X-GitHub-Login: ivanovs-4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/gnunet.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/gnunet.nix b/nixos/modules/services/networking/gnunet.nix
index 5c41967d279b..75df6dd7951a 100644
--- a/nixos/modules/services/networking/gnunet.nix
+++ b/nixos/modules/services/networking/gnunet.nix
@@ -155,7 +155,7 @@ in
       description = "GNUnet";
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
-      restartTriggers = [ configFile ];
+      restartTriggers = [ "/etc/gnunet.conf" ];
       path = [ cfg.package pkgs.miniupnpc ];
       serviceConfig.ExecStart = "${cfg.package}/lib/gnunet/libexec/gnunet-service-arm -c /etc/gnunet.conf";
       serviceConfig.User = "gnunet";
