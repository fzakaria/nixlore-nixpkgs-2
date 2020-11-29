From: "Marc 'risson' Schmitt" <marc.schmitt@risson.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/23] security.pam: fix some typos and clarify some descriptions
Date: Sun, 29 Nov 2020 05:05:55 +0000
Message-ID: <105319.patch.95f1bc1cd6d6@nixpkgs.nixlore.dev>
In-Reply-To: <105319@nixpkgs.nixlore.dev>
References: <105319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105319/commits/95f1bc1cd6d617960dc94532276d3c498cef6c8f
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marc 'risson' Schmitt <marc.schmitt@risson.space>
---
 nixos/modules/security/pam/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/security/pam/default.nix b/nixos/modules/security/pam/default.nix
index 369b48451ba6..940d2385e0cb 100644
--- a/nixos/modules/security/pam/default.nix
+++ b/nixos/modules/security/pam/default.nix
@@ -16,14 +16,14 @@ let
         default = entryType;
         internal = true;
         description = ''
-          The PAM type for this module. This should not be set manually.
+          The PAM type for this entry. This should not be set manually.
         '';
       };
 
       control = mkOption {
         type = pamLib.controlType;
         description = ''
-          The PAM control for this module. It can be either on of the
+          The PAM control for this entry. It can be either on of the
           historical basic control keywords, of a set of result-actions pairs.
         '';
         apply = value: if isString value then value else
@@ -32,13 +32,13 @@ let
 
       path = mkOption {
         type = types.str;
-        description = "The path to this module shared library";
+        description = "The path to this entry shared library";
       };
 
       args = mkOption {
         default = [];
         type = types.listOf types.str;
-        description = "Arbitrary string arguments passed to this modules.";
+        description = "Arbitrary string arguments passed to this entry.";
         apply = value: concatStringsSep " " (map toString value);
       };
 
@@ -46,7 +46,8 @@ let
         type = types.int;
         description = ''
           The order in which this module appears in the PAM service.
-          Lower means firster.
+          The lower this values, the higher the entry will appear in the
+          resulting PAM file.
         '';
       };
 
