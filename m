From: "Deven Lahoti" <deven.lahoti@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/modules/config/pulseaudio: add support for custom ALSA paths and profiles
Date: Wed, 04 Nov 2020 02:01:21 +0000
Message-ID: <102691.patch.b107f8b43610@nixpkgs.nixlore.dev>
In-Reply-To: <102691@nixpkgs.nixlore.dev>
References: <102691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102691/commits/b107f8b43610243a445d64e16dd2adb74ae921ec
X-GitHub-Login: dmanam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adapted from https://releases.nixos.org/nix-dev/2015-November/018625.html

This allows packages to provide custom profiles, which is potentially
necessary for sound cards with poor upstream support. It also adds a
configuration option for users to define extra profiles in the default
profile set.
---
 nixos/modules/config/pulseaudio.nix | 62 ++++++++++++++++++++++++++++-
 1 file changed, 61 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/pulseaudio.nix b/nixos/modules/config/pulseaudio.nix
index 408d0a9c33f2..0e741f8ae357 100644
--- a/nixos/modules/config/pulseaudio.nix
+++ b/nixos/modules/config/pulseaudio.nix
@@ -79,6 +79,41 @@ let
     ${alsaCfg.extraConfig}
   '');
 
+  # Create a directory full of configuration files for PulseAudio to use for
+  # various modules. Packages are scanned similiar how udev does it.
+  moduleEnvVars = {
+    PA_ALSA_PATHS_DIR = "${moduleConf}/alsa-paths";
+    PA_ALSA_PROFILE_SETS_DIR = "${moduleConf}/alsa-profiles";
+  };
+  moduleConf = stdenv.mkDerivation {
+    name = "pulseaudio-moduleconf";
+
+    preferLocalBuild = true;
+    allowSubstitutes = false;
+
+    buildCommand = ''
+      mkdir -p $out/{alsa-profiles,alsa-paths}
+      shopt -s nullglob
+      set +o pipefail
+
+      function copy_dir() {
+        for j in $1/$2/*; do
+          echo "Copying $i to $out/$3/$(basename $j)"
+          cat $j > $out/$3/$(basename $j)
+        done
+      }
+
+      for i in ${toString (reverseList cfg.packages)}; do
+        echo "Adding configuration for package $i"
+        copy_dir $i/share/pulseaudio/alsa-mixer profile-sets alsa-profiles
+        copy_dir $i/share/pulseaudio/alsa-mixer paths alsa-paths
+      done
+
+      echo "Appending extra default profile set configuration"
+      cat ${writeText "extraProfileConf" cfg.extraProfileConf} >> $out/alsa-profiles/default.conf
+    '';
+  };
+
 in {
 
   options = {
@@ -142,6 +177,26 @@ in {
         '';
       };
 
+      extraProfileConf = mkOption {
+        type = types.lines;
+        default = "";
+        description = ''
+          Extra configuration appended to the default ALSA profile set <filename>alsa-mixer/profile-sets/default.conf</filename>.
+        '';
+      };
+
+      packages = mkOption {
+        type = types.listOf types.package;
+        default = [];
+        description = ''
+          List of packages containing additional PulseAudio configuration.
+          All files found in the following directories:
+          <filename><replaceable>pkg</replaceable>/share/pulseaudio/alsa-mixer/profile-sets</filename>
+          <filename><replaceable>pkg</replaceable>/share/pulseaudio/alsa-mixer/paths</filename>
+          will be included.
+        '';
+      };
+
       package = mkOption {
         type = types.package;
         default = pkgs.pulseaudio;
@@ -225,6 +280,8 @@ in {
     (mkIf cfg.enable {
       environment.systemPackages = [ overriddenPackage ];
 
+      hardware.pulseaudio.packages = [ overriddenPackage ];
+
       sound.enable = true;
 
       environment.etc = {
@@ -280,6 +337,7 @@ in {
       systemd.user = {
         services.pulseaudio = {
           restartIfChanged = true;
+          environment = moduleEnvVars;
           serviceConfig = {
             RestartSec = "500ms";
             PassEnvironment = "DISPLAY";
@@ -308,7 +366,9 @@ in {
         description = "PulseAudio System-Wide Server";
         wantedBy = [ "sound.target" ];
         before = [ "sound.target" ];
-        environment.PULSE_RUNTIME_PATH = stateDir;
+        environment = moduleEnvVars // {
+          PULSE_RUNTIME_PATH = stateDir;
+        };
         serviceConfig = {
           Type = "notify";
           ExecStart = "${binaryNoDaemon} --log-level=${cfg.daemon.logLevel} --system -n --file=${myConfigFile}";
