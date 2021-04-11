From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Revert "nixos/home-assistant: use overridePythonAttrs"
Date: Sun, 11 Apr 2021 22:01:26 +0000
Message-ID: <119191.patch.485034873f6d@nixpkgs.nixlore.dev>
In-Reply-To: <119191@nixpkgs.nixlore.dev>
References: <119191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119191/commits/485034873f6d8bc8b86cb768c7144a9f9e789724
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit f9bd8b1b7bda019a823e93a0ecb719e15ac620cb.
---
 nixos/modules/services/misc/home-assistant.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/misc/home-assistant.nix b/nixos/modules/services/misc/home-assistant.nix
index f6398c083979..5cfadf81b978 100644
--- a/nixos/modules/services/misc/home-assistant.nix
+++ b/nixos/modules/services/misc/home-assistant.nix
@@ -183,12 +183,12 @@ in {
     };
 
     package = mkOption {
-      default = pkgs.home-assistant.overridePythonAttrs (oldAttrs: {
-        doCheck = false;
+      default = pkgs.home-assistant.overrideAttrs (oldAttrs: {
+        doInstallCheck = false;
       });
       defaultText = literalExample ''
-        pkgs.home-assistant.overridePythonAttrs (oldAttrs: {
-          doCheck = false;
+        pkgs.home-assistant.overrideAttrs (oldAttrs: {
+          doInstallCheck = false;
         })
       '';
       type = types.package;
