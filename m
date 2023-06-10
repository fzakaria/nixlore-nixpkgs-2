From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nixos/activatable-system: Make substitutions explicit
Date: Sat, 10 Jun 2023 13:39:46 +0000
Message-ID: <237040.patch.193f4fea90a1@nixpkgs.nixlore.dev>
In-Reply-To: <237040@nixpkgs.nixlore.dev>
References: <237040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237040/commits/193f4fea90a1b26d7bbf8d04b60f6522e830dd65
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This helps with understanding the code.
We might make this not depend on environment variables later.
systemBuilderArgs is a form of global state, which isn't helpful.
---
 .../system/activation/activatable-system.nix       | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/activation/activatable-system.nix b/nixos/modules/system/activation/activatable-system.nix
index 656049053f15..1fbcd6dca6da 100644
--- a/nixos/modules/system/activation/activatable-system.nix
+++ b/nixos/modules/system/activation/activatable-system.nix
@@ -34,7 +34,19 @@ in
       unset activationScript dryActivationScript
 
       mkdir $out/bin
-      substituteAll ${./switch-to-configuration.pl} $out/bin/switch-to-configuration
+      substitute ${./switch-to-configuration.pl} $out/bin/switch-to-configuration \
+        --subst-var coreutils \
+        --subst-var distroId \
+        --subst-var installBootLoader \
+        --subst-var localeArchive \
+        --subst-var out \
+        --subst-var perl \
+        --subst-var shell \
+        --subst-var su \
+        --subst-var systemd \
+        --subst-var utillinux \
+        ;
+
       chmod +x $out/bin/switch-to-configuration
       ${optionalString (pkgs.stdenv.hostPlatform == pkgs.stdenv.buildPlatform) ''
         if ! output=$($perl/bin/perl -c $out/bin/switch-to-configuration 2>&1); then
