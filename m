From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mailman: uwsgi listen on ipv6
Date: Wed, 08 Jun 2022 11:34:53 +0000
Message-ID: <176878.patch.fce705394845@nixpkgs.nixlore.dev>
In-Reply-To: <176878@nixpkgs.nixlore.dev>
References: <176878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176878/commits/fce7053948452624844b6b903bd24e0a409c441b
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/mailman.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/mail/mailman.nix b/nixos/modules/services/mail/mailman.nix
index 5b714c384de3..f864610e1bfa 100644
--- a/nixos/modules/services/mail/mailman.nix
+++ b/nixos/modules/services/mail/mailman.nix
@@ -401,7 +401,7 @@ in {
           plugins = ["python3"];
           home = webEnv;
           module = "mailman_web.wsgi";
-          http = "127.0.0.1:18507";
+          http = "[::1]:18507";
         };
         uwsgiConfigFile = pkgs.writeText "uwsgi-mailman.json" (builtins.toJSON uwsgiConfig);
       in {
