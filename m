From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx-sso: add environmentfile config load
Date: Mon, 14 Sep 2020 20:49:07 +0000
Message-ID: <98001.patch.8a4b5502f87c@nixpkgs.nixlore.dev>
In-Reply-To: <98001@nixpkgs.nixlore.dev>
References: <98001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98001/commits/8a4b5502f87c347c7f0cec0f33906569596202d4
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/nginx-sso.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/security/nginx-sso.nix b/nixos/modules/services/security/nginx-sso.nix
index 50d250fc4d76..3e3138538273 100644
--- a/nixos/modules/services/security/nginx-sso.nix
+++ b/nixos/modules/services/security/nginx-sso.nix
@@ -46,6 +46,15 @@ in {
         as a Nix attribute set.
       '';
     };
+
+    environmentFile = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      description = ''
+        File containing environment variables in systemd EnvironmentFile format.
+        <literal>COOKIE_AUTHENTICATION_KEY</literal> is a supported variable.
+      '';
+    };
   };
 
   config = mkIf cfg.enable {
@@ -59,6 +68,7 @@ in {
             --config ${configYml} \
             --frontend-dir ${pkg}/share/frontend
         '';
+        EnvironmentFile = cfg.environmentFile;
         Restart = "always";
         DynamicUser = true;
       };
