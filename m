From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] nixos/shellhub-agent: use mkPackageOption to simplify code
Date: Wed, 13 Apr 2022 19:00:50 +0000
Message-ID: <168518.patch.09d8df2d84a7@nixpkgs.nixlore.dev>
In-Reply-To: <168518@nixpkgs.nixlore.dev>
References: <168518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168518/commits/09d8df2d84a716ec0be7ed9f2bf86ff4a703396e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
(cherry picked from commit bd3b046ac85758208b362e0b4234fb0466cd5cbd)
---
 nixos/modules/services/networking/shellhub-agent.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/nixos/modules/services/networking/shellhub-agent.nix b/nixos/modules/services/networking/shellhub-agent.nix
index ffab9fb69d23..ce0a6d99927c 100644
--- a/nixos/modules/services/networking/shellhub-agent.nix
+++ b/nixos/modules/services/networking/shellhub-agent.nix
@@ -14,14 +14,7 @@ in
 
       enable = mkEnableOption "ShellHub Agent daemon";
 
-      package = mkOption {
-        type = types.package;
-        default = pkgs.shellhub-agent;
-        defaultText = literalExpression "pkgs.shellhub-agent";
-        description = ''
-          Which ShellHub Agent package to use.
-        '';
-      };
+      package = mkPackageOption pkgs "shellhub-agent" { };
 
       preferredHostname = mkOption {
         type = types.str;
