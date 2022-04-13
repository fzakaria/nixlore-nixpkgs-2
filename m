From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] nixos/shellhub-agent: use mkEnableOption to simplify code
Date: Wed, 13 Apr 2022 19:00:46 +0000
Message-ID: <168518.patch.9bbb68fe6c8c@nixpkgs.nixlore.dev>
In-Reply-To: <168518@nixpkgs.nixlore.dev>
References: <168518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168518/commits/9bbb68fe6c8c8274e01e8c55ddfa73f80d5502ea
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
(cherry picked from commit a62471fc65888bb0ba7b6d8b79352a560cb1629f)
---
 nixos/modules/services/networking/shellhub-agent.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/nixos/modules/services/networking/shellhub-agent.nix b/nixos/modules/services/networking/shellhub-agent.nix
index c7f3f9184c4f..7a92636b5e37 100644
--- a/nixos/modules/services/networking/shellhub-agent.nix
+++ b/nixos/modules/services/networking/shellhub-agent.nix
@@ -12,14 +12,7 @@ in
 
     services.shellhub-agent = {
 
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Whether to enable the ShellHub Agent daemon, which allows
-          secure remote logins.
-        '';
-      };
+      enable = mkEnableOption "ShellHub Agent daemon";
 
       package = mkOption {
         type = types.package;
