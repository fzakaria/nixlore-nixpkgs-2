From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/home-assistant: Don't test matter
Date: Fri, 19 May 2023 22:33:26 +0000
Message-ID: <232903.patch.ee683572054e@nixpkgs.nixlore.dev>
In-Reply-To: <232903@nixpkgs.nixlore.dev>
References: <232903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232903/commits/ee683572054e8caea194693419c46c8d17422999
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is affected by the OpenSSL 1.1 EOL and removing it makes hydra build
this test again.
---
 nixos/tests/home-assistant.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/tests/home-assistant.nix b/nixos/tests/home-assistant.nix
index 22a63cc73664..cef0f97c194c 100644
--- a/nixos/tests/home-assistant.nix
+++ b/nixos/tests/home-assistant.nix
@@ -64,7 +64,6 @@ in {
         # include some popular integrations, that absolutely shouldn't break
         esphome = {};
         knx = {};
-        matter = {};
         shelly = {};
         zha = {};
 
