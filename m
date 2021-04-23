From: =?utf-8?b?SmFuLU9saXZlciAnSmFub25hcmQnIE9wZGVuaMO2dmVs?= <jan.opdenhoevel@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/home-assistant: change systemd network target
Date: Fri, 23 Apr 2021 07:43:45 +0000
Message-ID: <120309.patch.76b566118306@nixpkgs.nixlore.dev>
In-Reply-To: <120309@nixpkgs.nixlore.dev>
References: <120309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120309/commits/76b5661183066fde5afb3817dfd0e54c97563a4b
X-GitHub-Login: JOOpdenhoevel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many Home Assistant integrations pull in information from websites
at early stages and therefore need a fully set-up network config.
---
 nixos/modules/services/misc/home-assistant.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/home-assistant.nix b/nixos/modules/services/misc/home-assistant.nix
index 0590f54ae60e..1f26ca75e4b2 100644
--- a/nixos/modules/services/misc/home-assistant.nix
+++ b/nixos/modules/services/misc/home-assistant.nix
@@ -233,7 +233,7 @@ in {
 
     systemd.services.home-assistant = {
       description = "Home Assistant";
-      after = [ "network.target" ];
+      after = [ "network-online.target" ];
       preStart = optionalString (cfg.config != null) (if cfg.configWritable then ''
         cp --no-preserve=mode ${configFile} "${cfg.configDir}/configuration.yaml"
       '' else ''
