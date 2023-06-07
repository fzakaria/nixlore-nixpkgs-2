From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/22] nixos/tests/home-assistant: Drop esphome, fix post-restart expectation
Date: Wed, 07 Jun 2023 21:57:27 +0000
Message-ID: <236534.patch.4540dad9e7b4@nixpkgs.nixlore.dev>
In-Reply-To: <236534@nixpkgs.nixlore.dev>
References: <236534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236534/commits/4540dad9e7b4962e11864c042fa1d65cdf5d3455
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mentioning esphome in the config is now causing an error. Check for the
backup module post-restart, not esphome.
---
 nixos/tests/home-assistant.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/tests/home-assistant.nix b/nixos/tests/home-assistant.nix
index cef0f97c194c..e06c52a5f41c 100644
--- a/nixos/tests/home-assistant.nix
+++ b/nixos/tests/home-assistant.nix
@@ -62,7 +62,6 @@ in {
         frontend = {};
 
         # include some popular integrations, that absolutely shouldn't break
-        esphome = {};
         knx = {};
         shelly = {};
         zha = {};
@@ -198,7 +197,7 @@ in {
 
     with subtest("Check that new components get setup after restart"):
         journal = get_journal_since(cursor)
-        for domain in ["esphome"]:
+        for domain in ["backup"]:
             assert f"Setup of domain {domain} took" in journal, f"{domain} setup missing"
 
     with subtest("Check that no errors were logged"):
