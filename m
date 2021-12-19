From: "Sergey Ivanov" <ivanovs-4@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update nixos/modules/services/networking/gnunet.nix
Date: Sun, 19 Dec 2021 05:21:46 +0000
Message-ID: <151269.patch.202373b03c7f@nixpkgs.nixlore.dev>
In-Reply-To: <151269@nixpkgs.nixlore.dev>
References: <151269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151269/commits/202373b03c7f2789fc273b1df19f51ed30a3b239
X-GitHub-Login: ivanovs-4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jörg Thalheim <Mic92@users.noreply.github.com>
---
 nixos/modules/services/networking/gnunet.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/gnunet.nix b/nixos/modules/services/networking/gnunet.nix
index 75df6dd7951a..8f48c692e378 100644
--- a/nixos/modules/services/networking/gnunet.nix
+++ b/nixos/modules/services/networking/gnunet.nix
@@ -155,7 +155,7 @@ in
       description = "GNUnet";
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
-      restartTriggers = [ "/etc/gnunet.conf" ];
+      restartTriggers = [ config.environment.etc."gnunet.conf".source ];
       path = [ cfg.package pkgs.miniupnpc ];
       serviceConfig.ExecStart = "${cfg.package}/lib/gnunet/libexec/gnunet-service-arm -c /etc/gnunet.conf";
       serviceConfig.User = "gnunet";
