From: =?utf-8?q?Milan_P=C3=A4ssler?= <mil@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] nixos/jicofo: use ExecStart instead of script
Date: Mon, 06 Jul 2020 15:24:06 +0000
Message-ID: <92468.patch.d3a26a5ecd81@nixpkgs.nixlore.dev>
In-Reply-To: <92468@nixpkgs.nixlore.dev>
References: <92468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92468/commits/d3a26a5ecd81e3aa1618679e05759083c9b5a9af
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/jicofo.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/networking/jicofo.nix b/nixos/modules/services/networking/jicofo.nix
index 8c4926009443..2142d8f75917 100644
--- a/nixos/modules/services/networking/jicofo.nix
+++ b/nixos/modules/services/networking/jicofo.nix
@@ -105,17 +105,16 @@ in
       ];
       environment.JAVA_SYS_PROPS = concatStringsSep " " (mapAttrsToList (k: v: "${k}=${toString v}") jicofoProps);
 
-      script = ''
-        ${pkgs.jicofo}/bin/jicofo \
-          --host=${cfg.xmppHost} \
-          --domain=${if cfg.xmppDomain == null then cfg.xmppHost else cfg.xmppDomain} \
-          --secret=$(cat ${cfg.componentPasswordFile}) \
-          --user_name=${cfg.userName} \
-          --user_domain=${cfg.userDomain} \
-          --user_password=$(cat ${cfg.userPasswordFile})
-      '';
-
       serviceConfig = {
+        ExecStart = ''
+          ${pkgs.jicofo}/bin/jicofo \
+            --host=${cfg.xmppHost} \
+            --domain=${if cfg.xmppDomain == null then cfg.xmppHost else cfg.xmppDomain} \
+            --secret=$(cat ${cfg.componentPasswordFile}) \
+            --user_name=${cfg.userName} \
+            --user_domain=${cfg.userDomain} \
+            --user_password=$(cat ${cfg.userPasswordFile})
+        '';
         Type = "exec";
 
         DynamicUser = true;
