From: "ivanbrennan" <ivan.brennan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/pulseaudio: support32Bit no longer supported
Date: Sun, 30 Jan 2022 04:11:39 +0000
Message-ID: <157352.patch.ddd16ebe5557@nixpkgs.nixlore.dev>
In-Reply-To: <157352@nixpkgs.nixlore.dev>
References: <157352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157352/commits/ddd16ebe55572e050cbbbcde9589f870623ff22a
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use an assertion to display a proper error message if the user's config
has the `support32Bit` option enabled. Example error output:

  error:
         Failed assertions:
         - `hardware.pulseaudio.support32Bit` is no longer supported.
---
 nixos/modules/config/pulseaudio.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/nixos/modules/config/pulseaudio.nix b/nixos/modules/config/pulseaudio.nix
index 09158e3cae73..4cc6c4df7463 100644
--- a/nixos/modules/config/pulseaudio.nix
+++ b/nixos/modules/config/pulseaudio.nix
@@ -101,6 +101,14 @@ in {
         '';
       };
 
+      support32Bit = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          This option is no longer supported, and will eventually be removed.
+        '';
+      };
+
       configFile = mkOption {
         type = types.nullOr types.path;
         description = ''
@@ -210,6 +218,11 @@ in {
     }
 
     (mkIf cfg.enable {
+      assertions = [{
+        assertion = !cfg.support32Bit;
+        message = "`hardware.pulseaudio.support32Bit` is no longer supported.";
+      }];
+
       environment.systemPackages = [ overriddenPackage ];
 
       sound.enable = true;
