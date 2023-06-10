From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] nixos/activatable-system: Make system builder commands env independent
Date: Sat, 10 Jun 2023 13:39:47 +0000
Message-ID: <237040.patch.990b72f6af56@nixpkgs.nixlore.dev>
In-Reply-To: <237040@nixpkgs.nixlore.dev>
References: <237040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237040/commits/990b72f6af560fd43884338f2d442230d4c18137
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way it will be easier to reuse in a different context, such as
a separate build of the activation script by itself (TBD).
---
 .../system/activation/activatable-system.nix  | 23 +++++++++++--------
 nixos/modules/system/activation/top-level.nix |  2 ++
 2 files changed, 15 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/system/activation/activatable-system.nix b/nixos/modules/system/activation/activatable-system.nix
index 1fbcd6dca6da..ee956434ccef 100644
--- a/nixos/modules/system/activation/activatable-system.nix
+++ b/nixos/modules/system/activation/activatable-system.nix
@@ -13,6 +13,9 @@ let
   inherit (lib)
     optionalString
     ;
+
+  perlWrapped = pkgs.perl.withPackages (p: with p; [ ConfigIniFiles FileSlurp ]);
+
 in
 {
   config = {
@@ -35,21 +38,21 @@ in
 
       mkdir $out/bin
       substitute ${./switch-to-configuration.pl} $out/bin/switch-to-configuration \
-        --subst-var coreutils \
-        --subst-var distroId \
-        --subst-var installBootLoader \
-        --subst-var localeArchive \
         --subst-var out \
-        --subst-var perl \
-        --subst-var shell \
-        --subst-var su \
-        --subst-var systemd \
-        --subst-var utillinux \
+        --subst-var-by coreutils "${pkgs.coreutils}" \
+        --subst-var-by distroId ${lib.escapeShellArg config.system.nixos.distroId} \
+        --subst-var-by installBootLoader ${lib.escapeShellArg config.system.build.installBootLoader} \
+        --subst-var-by localeArchive "${config.i18n.glibcLocales}/lib/locale/locale-archive" \
+        --subst-var-by perl "${perlWrapped}" \
+        --subst-var-by shell "${pkgs.bash}/bin/sh" \
+        --subst-var-by su "${pkgs.shadow.su}/bin/su" \
+        --subst-var-by systemd "${config.systemd.package}"\
+        --subst-var-by utillinux "${pkgs.util-linux}" \
         ;
 
       chmod +x $out/bin/switch-to-configuration
       ${optionalString (pkgs.stdenv.hostPlatform == pkgs.stdenv.buildPlatform) ''
-        if ! output=$($perl/bin/perl -c $out/bin/switch-to-configuration 2>&1); then
+        if ! output=$(${perlWrapped}/bin/perl -c $out/bin/switch-to-configuration 2>&1); then
           echo "switch-to-configuration syntax is not valid:"
           echo "$output"
           exit 1
diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index 22bc6e6b92a3..de7615a3ea3c 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -81,6 +81,8 @@ let
     passAsFile = [ "extraDependencies" ];
     buildCommand = systemBuilder;
 
+    # Some of these variables may be unused, but without certainly, removing
+    # them runs a risk of breaking out of tree systemBuilderCommands
     inherit (pkgs) coreutils;
     systemd = config.systemd.package;
     shell = "${pkgs.bash}/bin/sh";
