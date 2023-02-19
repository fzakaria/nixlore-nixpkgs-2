From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/tests/home-assistant: Resolve deprecation warning
Date: Sun, 19 Feb 2023 05:29:23 +0000
Message-ID: <217089.patch.f98462a27d09@nixpkgs.nixlore.dev>
In-Reply-To: <217089@nixpkgs.nixlore.dev>
References: <217089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217089/commits/f98462a27d097f1b8397ed07ca545b26009bf6c9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> trace: warning: Module argument `nodes.hass.config` is deprecated. Use `nodes.hass` instead.
---
 nixos/tests/home-assistant.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/home-assistant.nix b/nixos/tests/home-assistant.nix
index aec4784e9c5f..8585cb3585fe 100644
--- a/nixos/tests/home-assistant.nix
+++ b/nixos/tests/home-assistant.nix
@@ -112,7 +112,7 @@ in {
   };
 
   testScript = { nodes, ... }: let
-    system = nodes.hass.config.system.build.toplevel;
+    system = nodes.hass.system.build.toplevel;
   in
   ''
     import json
