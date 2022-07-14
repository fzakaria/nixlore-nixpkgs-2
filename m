From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/privacyidea-ldap-proxy: always run envsubst
Date: Thu, 14 Jul 2022 21:52:10 +0000
Message-ID: <181528.patch.4adf26f01893@nixpkgs.nixlore.dev>
In-Reply-To: <181528@nixpkgs.nixlore.dev>
References: <181528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181528/commits/4adf26f01893ed98f9ebbc55cbf87cb1be57a54a
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise the file doesn't exist at the expected location.
---
 nixos/modules/services/security/privacyidea.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/security/privacyidea.nix b/nixos/modules/services/security/privacyidea.nix
index 190feaf657f3..d48266e4a759 100644
--- a/nixos/modules/services/security/privacyidea.nix
+++ b/nixos/modules/services/security/privacyidea.nix
@@ -330,9 +330,8 @@ in
           StateDirectory = "privacyidea-ldap-proxy";
           EnvironmentFile = mkIf (cfg.ldap-proxy.environmentFile != null)
             cfg.ldap-proxy.environmentFile;
-          ExecStartPre = mkIf (cfg.ldap-proxy.settings != {})
+          ExecStartPre =
             "${pkgs.writeShellScript "substitute-secrets-ldap-proxy" ''
-              set -x
               ${pkgs.envsubst}/bin/envsubst \
                 -i ${ldapProxyConfig} \
                 -o $STATE_DIRECTORY/ldap-proxy.ini
