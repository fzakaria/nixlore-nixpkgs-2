From: "Rens Porre" <rens@rytec.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nomachine-client: Added nomachine server and renamed to nomachine
Date: Sat, 01 Jan 2022 14:03:33 +0000
Message-ID: <153072.patch.63686e66b744@nixpkgs.nixlore.dev>
In-Reply-To: <153072@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072/commits/63686e66b7441ef5d5e7a6277d1c36c413548b05
X-GitHub-Login: rytec-nl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/admin/nomachine.nix    | 336 ++++++++++++++++++
 pkgs/tools/admin/nomachine-client/default.nix |  93 -----
 pkgs/tools/admin/nomachine/default.nix        | 240 +++++++++++++
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               |   2 +-
 6 files changed, 579 insertions(+), 94 deletions(-)
 create mode 100644 nixos/modules/services/admin/nomachine.nix
 delete mode 100644 pkgs/tools/admin/nomachine-client/default.nix
 create mode 100644 pkgs/tools/admin/nomachine/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 743485c9712b..dd698cd9469b 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -291,6 +291,7 @@
   ./security/tpm2.nix
   ./security/wrappers/default.nix
   ./services/admin/meshcentral.nix
+  ./services/admin/nomachine.nix
   ./services/admin/oxidized.nix
   ./services/admin/pgadmin.nix
   ./services/admin/salt/master.nix
diff --git a/nixos/modules/services/admin/nomachine.nix b/nixos/modules/services/admin/nomachine.nix
new file mode 100644
index 000000000000..2250a1583cb0
--- /dev/null
+++ b/nixos/modules/services/admin/nomachine.nix
@@ -0,0 +1,336 @@
+{ config
+, lib
+, pkgs
+, ...
+}:
+let
+  cfg = config.services.nxserver;
+
+  settingsFmt = rec {
+    type = with lib.types;
+      (attrsOf (nullOr (oneOf [ str int bool attrs (listOf str) ])))
+      // {
+        description = "settings option";
+      };
+
+    format = value:
+      lib.generators.toKeyValue
+        {
+          mkKeyValue = k: v:
+            let
+              default = lib.generators.mkKeyValueDefault { } " " k;
+            in
+            if lib.isAttrs v then
+              "Section \"${k}\"\n" + (format v) + "EndSection"
+            else if lib.isList v then
+              default ''"${lib.concatStringsSep "," v}"''
+            else if lib.isBool v then
+              default (if v == true then 1 else 0)
+            else if lib.isString v then
+              default ''"${v}"''
+            else
+              default v;
+        }
+        value;
+
+    generate = name: value:
+      pkgs.writeText name (
+        format value
+      );
+  };
+
+  serverCfgFile = settingsFmt.generate "server.cfg" cfg.serverSettings;
+  nodeCfgFile = settingsFmt.generate "node.cfg" cfg.nodeSettings;
+in
+{
+  options.services.nxserver = with lib; {
+    enable = mkEnableOption (lib.mdDoc ''the NoMachine remote desktop server'');
+
+    openFirewall = mkOption {
+      type = types.bool;
+      default = false;
+      description = lib.mdDoc ''
+        Whether to open the configured port in the firewall.
+      '';
+    };
+
+    package = mkOption {
+      description = lib.mdDoc ''
+        Package containing the nxserver package and configuration files.
+      '';
+      type = types.package;
+      default = pkgs.nomachine;
+      defaultText = lib.literalMD "pkgs.nomachine";
+    };
+
+    serverSettings = lib.mkOption {
+      description = lib.mdDoc ''
+        Settings for the NoMachine nxserver instance.
+      '';
+
+      default = { };
+      example = {
+        EnableDebug = true;
+        SessionLogLevel = 6;
+      };
+
+      type = lib.types.submodule {
+        freeformType = settingsFmt.type;
+
+        options.EnableDebug = lib.mkEnableOption (lib.mdDoc ''debug output'');
+        options.SessionLogLevel = lib.mkOption {
+          type = lib.types.int;
+          default = 6;
+          example = 6;
+          description = lib.mdDoc ''Debug output level'';
+        };
+      };
+    };
+
+    nodeSettings = lib.mkOption {
+      description = lib.mdDoc ''
+        Settings for the NoMachine nxnode instance.
+      '';
+
+      default = { };
+      example = {
+        EnableDebug = true;
+        SessionLogLevel = 6;
+      };
+
+      type = lib.types.submodule {
+        freeformType = settingsFmt.type;
+
+        options.EnableDebug = lib.mkEnableOption (lib.mdDoc ''debug output'');
+        options.SessionLogLevel = lib.mkOption {
+          type = lib.types.int;
+          default = 6;
+          example = 6;
+          description = lib.mdDoc ''Debug output level'';
+        };
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    users.users = {
+      "nx" = {
+        group = "nx";
+        isSystemUser = true;
+        shell = "${cfg.package}/NX/etc/nxserver";
+        home = "/var/lib/nxserver/nx";
+      };
+    };
+
+    users.groups = {
+      "nx" = { };
+    };
+
+    services.nxserver = {
+      serverSettings = {
+        ConfigFileVersion = "4.0";
+
+        AvailableSessionTypes = lib.mkDefault [
+          "unix-remote"
+          "unix-console"
+          "unix-default"
+          "unix-application"
+          "physical-desktop"
+          "shadow"
+        ];
+
+        EnablePasswordDB = lib.mkDefault false;
+
+        EnableFirewallConfiguration = lib.mkDefault false;
+
+        Server = lib.mkDefault {
+          Name = "Connection to localhost";
+          Host = "127.0.0.1";
+          Protocol = "NX";
+          Port = 4000;
+          Authentication = "password";
+        };
+      };
+
+      nodeSettings = {
+        ConfigFileVersion = "4.0";
+
+        AvailableSessionTypes = lib.mkDefault [
+          "unix-remote"
+          "unix-console"
+          "unix-default"
+          "unix-application"
+          "physical-desktop"
+          "shadow"
+        ];
+
+        AudioInterface = lib.mkDefault "pulseaudio";
+
+        EnableSmartcardSharing = lib.mkDefault true;
+        EnableCUPSSupport = lib.mkDefault false;
+
+        EnableEGLCapture = lib.mkDefault false;
+
+        DisplayServerThreads = lib.mkDefault "auto";
+        DisplayEncoderThreads = lib.mkDefault "auto";
+        EnableDirectXSupport = lib.mkDefault false;
+      };
+    };
+
+    security.pam.services.nx.text = ''
+      # This is a default PAM configuration for NoMachine. It is based on
+      # system's 'su' configuration and can be adjusted freely according
+      # to administrative needs on the system.
+
+      auth     include su
+      account  include su
+      password include su
+      session  include su
+    '';
+
+    security.pam.services.nxlimits.text = ''
+      # This is a default PAM configuration for NoMachine.
+      # Used to obtain nx user and nxhtd user limits.
+
+      session optional pam_limits.so
+    '';
+
+    environment.etc = {
+      "NX/server/localhost/server.cfg" = {
+        text = ''
+          ServerRoot = "${cfg.package}/NX"'';
+        mode = "644";
+      };
+
+      "NX/server/localhost/node.cfg" = {
+        text = ''NodeRoot = "${cfg.package}/NX"'';
+        mode = "644";
+      };
+
+      "NX/server/localhost/client.cfg" = {
+        text = ''ClientRoot = "${cfg.package}/NX"'';
+        mode = "644";
+      };
+
+      "NX/nxserver" = {
+        source = "${cfg.package}/bin/nxserver";
+        mode = "0755";
+      };
+
+      "NX/nxnode".source = "${cfg.package}/bin/nxnode";
+
+      "NX/server.cfg".source = serverCfgFile;
+      "NX/node.cfg".source = nodeCfgFile;
+    };
+
+    security.wrappers = {
+      nxexec = {
+        source = "${cfg.package}/NX/bin/nxexec.orig";
+        owner = "root";
+        group = "root";
+        setuid = true;
+      };
+    };
+
+    networking.firewall.allowedTCPPorts = lib.mkIf (cfg.openFirewall) [ cfg.serverSettings.Server.Port ];
+
+    systemd.services.nxserver = {
+      description = "NoMachine Server daemon";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "syslog.target" "network.target" "network-online.target" "display-manager.service" ];
+      wants = [ "network-online.target" ];
+      bindsTo = [ "display-manager.service" ];
+      restartTriggers = [ serverCfgFile nodeCfgFile ];
+
+      serviceConfig = {
+        User = "nx";
+        Group = "nx";
+
+        LogsDirectory = "nxserver";
+
+        StateDirectory = [
+          "nxserver"
+          "nxserver/db"
+          "nxserver/db/server"
+          "nxserver/nx"
+        ];
+
+        RuntimeDirectory = [
+          "nxserver"
+          "nxserver/run"
+          "nxserver/tmp"
+          "nxserver/scripts"
+        ];
+
+        ExecStartPre =
+          let
+            preStartScript = ''
+              set -euo pipefail
+
+              # always update to current version of files
+              cp ${cfg.package}/NX/etc.static/version /etc/NX/
+              cp ${cfg.package}/NX/etc.static/update.cfg /etc/NX/
+
+              if [ ! -f /etc/NX/usb.db ]; then
+                cp ${cfg.package}/NX/etc.static/usb.db /etc/NX/
+              fi
+
+              # nx processes run as user "nx" need to write state and lock files to /etc/NX
+              chown nx:nx /etc/NX
+
+              # Almost all shell scripts in scripts/restriced need u+s and to be owned by root
+              # Only symlinking the restricted folder does not work because of checks done by
+              # nxexec (symlink is not a folder)
+              cp -r ${cfg.package}/NX/scripts.static/* /run/nxserver/scripts/
+              for i in /run/nxserver/scripts/restricted/*.sh; do
+                file=$(basename "$i")
+                if [ "$file" != "nxfunct.sh" ] && [ "$file" != "nxlogrotate.sh" ]; then
+                  chown root:root "$i"
+                  chmod u+s "$i"
+                fi
+              done
+
+              # nxserver can only run after the previous commands
+
+              if [ ! -f /etc/NX/uuid ]; then
+                ${cfg.package}/NX/bin/nxkeygen -u > /etc/NX/uuid
+              fi
+
+              if [ ! -f /etc/NX/server.lic ]; then
+                cp ${cfg.package}/NX/etc.static/server.lic.sample /etc/NX/
+                /etc/NX/nxserver --validate
+                mv /etc/NX/server.lic.sample /etc/NX/server.lic
+                chown nx:root /etc/NX/server.lic
+                chmod 0400 /etc/NX/server.lic
+              fi
+
+              if [ ! -f /etc/NX/node.lic ]; then
+                cp ${cfg.package}/NX/etc.static/node.lic.sample /etc/NX/
+                /etc/NX/nxnode --validate
+                mv /etc/NX/node.lic.sample /etc/NX/node.lic
+                chown nx:root /etc/NX/node.lic
+                chmod 0400 /etc/NX/node.lic
+                /etc/NX/nxserver --validatenode
+              fi
+
+              # This inits the database with the localhost_4000 display entry
+              /etc/NX/nxserver --addtoredis
+
+              if [ ! -f /etc/NX/keys/host/nx_host_rsa_key ]; then
+                mkdir -p /etc/NX/keys/host
+                ${cfg.package}/NX/bin/nxkeygen -k /etc/NX/keys/host/nx_host_rsa_key -c /etc/NX/keys/host/nx_host_rsa_key.crt
+                chown -R nx:root /etc/NX/keys
+                chmod 0400 /etc/NX/keys/host/nx_host_rsa_key
+              fi
+            '';
+          in
+          "+${pkgs.writeShellScript "nxserver-prestart" preStartScript}";
+        ExecStart = "${cfg.package}/bin/nxserver --daemon";
+        KillMode = "process";
+        SuccessExitStatus = "0 SIGTERM";
+        Restart = "always";
+      };
+    };
+  };
+}
+
diff --git a/pkgs/tools/admin/nomachine-client/default.nix b/pkgs/tools/admin/nomachine-client/default.nix
deleted file mode 100644
index d0ed40c7d059..000000000000
--- a/pkgs/tools/admin/nomachine-client/default.nix
+++ /dev/null
@@ -1,93 +0,0 @@
-{ lib, stdenv, file, fetchurl, makeWrapper,
-  autoPatchelfHook, jsoncpp, libpulseaudio }:
-let
-  versionMajor = "7.10";
-  versionMinor = "1";
-  versionBuild_x86_64 = "1";
-  versionBuild_i686 = "1";
-in
-  stdenv.mkDerivation rec {
-    pname = "nomachine-client";
-    version = "${versionMajor}.${versionMinor}";
-
-    src =
-      if stdenv.hostPlatform.system == "x86_64-linux" then
-        fetchurl {
-          url = "https://download.nomachine.com/download/${versionMajor}/Linux/nomachine_${version}_${versionBuild_x86_64}_x86_64.tar.gz";
-          sha256 = "sha256-alClFaNbQ76r8LukbygesWWXA5rx6VEzxK+bY5tOfO0=";
-        }
-      else if stdenv.hostPlatform.system == "i686-linux" then
-        fetchurl {
-          url = "https://download.nomachine.com/download/${versionMajor}/Linux/nomachine_${version}_${versionBuild_i686}_i686.tar.gz";
-          sha256 = "sha256-UDvrjb/2rXvSvpiA+UwiVi4YyXhFLNiEtrszqjAPGXc=";
-        }
-      else
-        throw "NoMachine client is not supported on ${stdenv.hostPlatform.system}";
-
-    # nxusb-legacy is only needed for kernel versions < 3
-    postUnpack = ''
-      mv $(find . -type f -name nxclient.tar.gz) .
-      mv $(find . -type f -name nxplayer.tar.gz) .
-      rm -r NX/
-      tar xf nxclient.tar.gz
-      tar xf nxplayer.tar.gz
-      rm $(find . -maxdepth 1 -type f)
-      rm -r NX/share/src/nxusb-legacy
-      rm NX/bin/nxusbd-legacy NX/lib/libnxusb-legacy.so
-    '';
-
-    nativeBuildInputs = [ file makeWrapper autoPatchelfHook ];
-    buildInputs = [ jsoncpp libpulseaudio ];
-
-    installPhase = ''
-      rm bin/nxplayer bin/nxclient
-
-      mkdir -p $out/NX
-      cp -r bin lib share $out/NX/
-
-      ln -s $out/NX/bin $out/bin
-
-      for i in share/icons/*; do
-        if [[ -d "$i" ]]; then
-          mkdir -p "$out/share/icons/hicolor/$(basename $i)/apps"
-          cp "$i"/* "$out/share/icons/hicolor/$(basename $i)/apps/"
-        fi
-      done
-
-      mkdir $out/share/applications
-      cp share/applnk/player/xdg/*.desktop $out/share/applications/
-      cp share/applnk/client/xdg-mime/*.desktop $out/share/applications/
-
-      mkdir -p $out/share/mime/packages
-      cp share/applnk/client/xdg-mime/*.xml $out/share/mime/packages/
-
-      for i in $out/share/applications/*.desktop; do
-        substituteInPlace "$i" --replace /usr/NX/bin $out/bin
-      done
-    '';
-
-    postFixup = ''
-      makeWrapper $out/bin/nxplayer.bin $out/bin/nxplayer --set NX_SYSTEM $out/NX
-      makeWrapper $out/bin/nxclient.bin $out/bin/nxclient --set NX_SYSTEM $out/NX
-
-      # libnxcau.so needs libpulse.so.0 for audio to work, but doesn't
-      # have a DT_NEEDED entry for it.
-      patchelf --add-needed libpulse.so.0 $out/NX/lib/libnxcau.so
-    '';
-
-    dontBuild = true;
-    dontStrip = true;
-
-    meta = with lib; {
-      description = "NoMachine remote desktop client (nxplayer)";
-      homepage = "https://www.nomachine.com/";
-      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-      license = {
-        fullName = "NoMachine 7 End-User License Agreement";
-        url = "https://www.nomachine.com/licensing-7";
-        free = false;
-      };
-      maintainers = with maintainers; [ talyz ];
-      platforms = [ "x86_64-linux" "i686-linux" ];
-    };
-  }
diff --git a/pkgs/tools/admin/nomachine/default.nix b/pkgs/tools/admin/nomachine/default.nix
new file mode 100644
index 000000000000..1d23cd5acef2
--- /dev/null
+++ b/pkgs/tools/admin/nomachine/default.nix
@@ -0,0 +1,240 @@
+{ lib
+, stdenv
+, file
+, fetchurl
+, makeWrapper
+, autoPatchelfHook
+, bash
+, gawk
+, coreutils
+, xorg
+, gnugrep
+, gnused
+, uni2ascii
+, dbus
+, libkrb5
+, linux-pam
+, nx-libs
+, libGL
+, perl
+, jsoncpp
+, pulseaudio
+, alsa-utils
+, procps
+, kmod
+, bintools-unwrapped
+, libpulseaudio
+, linuxPackages
+,
+}:
+let
+  versionMajor = "7.10";
+  versionMinor = "1";
+  versionBuild_x86_64 = "1";
+  versionBuild_i686 = "1";
+in
+stdenv.mkDerivation rec {
+  pname = "nomachine";
+  version = "${versionMajor}.${versionMinor}";
+
+  src =
+    if stdenv.hostPlatform.system == "x86_64-linux"
+    then
+      fetchurl
+        {
+          url = "https://download.nomachine.com/download/${versionMajor}/Linux/nomachine_${version}_${versionBuild_x86_64}_x86_64.tar.gz";
+          sha256 = "sha256-alClFaNbQ76r8LukbygesWWXA5rx6VEzxK+bY5tOfO0=";
+        }
+    else if stdenv.hostPlatform.system == "i686-linux"
+    then
+      fetchurl
+        {
+          url = "https://download.nomachine.com/download/${versionMajor}/Linux/nomachine_${version}_${versionBuild_i686}_i686.tar.gz";
+          sha256 = "sha256-UDvrjb/2rXvSvpiA+UwiVi4YyXhFLNiEtrszqjAPGXc=";
+        }
+    else throw "NoMachine client is not supported on ${stdenv.hostPlatform.system}";
+
+  # nxusb-legacy is only needed for kernel versions < 3
+  postUnpack = ''
+    mv $(find . -type f -name nxserver.tar.gz) .
+    mv $(find . -type f -name nxnode.tar.gz) .
+    mv $(find . -type f -name nxclient.tar.gz) .
+    mv $(find . -type f -name nxplayer.tar.gz) .
+    rm -r NX/
+    tar xf nxserver.tar.gz
+    tar xf nxnode.tar.gz
+    tar xf nxclient.tar.gz
+    tar xf nxplayer.tar.gz
+    rm $(find . -maxdepth 1 -type f)
+    rm -r NX/share/src/nxusb-legacy
+    rm NX/bin/nxusbd-legacy NX/lib/libnxusb-legacy.so
+  '';
+
+  nativeBuildInputs = [ uni2ascii coreutils file makeWrapper autoPatchelfHook linuxPackages.kernel.moduleBuildDependencies ];
+  buildInputs = [ libGL dbus libkrb5 linux-pam perl nx-libs jsoncpp libpulseaudio ];
+
+  kernel = linuxPackages.kernel.dev;
+  kernelVersion = linuxPackages.kernel.modDirVersion;
+
+  buildPhase = ''
+    pushd share/src/nxusb
+    KDIR="${kernel}/lib/modules/${kernelVersion}/build" make
+    cp nxusb.ko ../../../bin/drivers/
+    KDIR="${kernel}/lib/modules/${kernelVersion}/build" make clean
+    popd
+  '';
+
+  installPhase = ''
+    rm bin/nxserver bin/nxclient bin/nxplayer
+
+    mkdir -p $out/NX
+    cp -r etc scripts bin lib share $out/NX/
+
+    ln -s $out/NX/bin $out/bin
+
+    ### NXSERVER SETUP BEGIN
+    ln -s $out/bin/nxserver $out/NX/etc/
+    mkdir -p $out/NX/scripts/etc/server/localhost
+    ln -s /etc/NX/server/localhost/server.cfg $out/NX/scripts/etc/server/localhost/server.cfg
+    ln -s /etc/NX/server/localhost/node.cfg $out/NX/scripts/etc/server/localhost/node.cfg
+
+    mv $out/NX/etc/usb.db.sample            $out/NX/etc/usb.db
+
+    # make sure we can symlink a writable etc to /var
+    mv $out/NX/etc $out/NX/etc.static
+
+    # nxserver depends on the systemd service to create these paths
+    mkdir $out/NX/var
+    ln -s /run/nxserver/run           $out/NX/var/run
+    ln -s /run/nxserver/tmp           $out/NX/var/tmp
+    ln -s /var/lib/nxserver/db        $out/NX/var/db
+    ln -s /var/log/nxserver           $out/NX/var/log
+    ln -s /etc/NX                     $out/NX/etc
+
+    # Everything is hardcoded
+    for i in $out/NX/scripts/restricted/*.sh; do
+      substituteInPlace "$i" --replace /bin/echo ${coreutils}/bin/echo
+      substituteInPlace "$i" --replace /bin/ls ${coreutils}/bin/ls
+      substituteInPlace "$i" --replace /bin/cat ${coreutils}/bin/cat
+      substituteInPlace "$i" --replace /bin/kill ${coreutils}/bin/kill
+      substituteInPlace "$i" --replace /usr/bin/cut ${coreutils}/bin/cut
+      substituteInPlace "$i" --replace /bin/mkdir ${coreutils}/bin/mkdir
+      substituteInPlace "$i" --replace /bin/rm ${coreutils}/bin/rm
+      substituteInPlace "$i" --replace /bin/cp ${coreutils}/bin/cp
+      substituteInPlace "$i" --replace /bin/mv ${coreutils}/bin/mv
+      substituteInPlace "$i" --replace /bin/chmod ${coreutils}/bin/chmod
+      substituteInPlace "$i" --replace /bin/chown ${coreutils}/bin/chown
+      substituteInPlace "$i" --replace /bin/id ${coreutils}/bin/id
+      substituteInPlace "$i" --replace /bin/pwd ${coreutils}/bin/pwd
+      substituteInPlace "$i" --replace /bin/sleep ${coreutils}/bin/sleep
+      substituteInPlace "$i" --replace /usr/bin/whoami ${coreutils}/bin/whoami
+      substituteInPlace "$i" --replace /usr/bin/expr ${coreutils}/bin/expr
+      substituteInPlace "$i" --replace /bin/uname ${coreutils}/bin/uname
+      substituteInPlace "$i" --replace /bin/awk ${gawk}/bin/awk
+      substituteInPlace "$i" --replace /bin/grep ${gnugrep}/bin/grep
+      substituteInPlace "$i" --replace /bin/sed ${gnused}/bin/sed
+      substituteInPlace "$i" --replace /usr/bin/sudo /run/wrappers/bin/sudo
+      if [ "$i" != "$out/NX/scripts/restricted/nxusb.sh" ]; then
+        substituteInPlace "$i" --replace /bin/su /run/wrappers/bin/su
+      fi
+      substituteInPlace "$i" --replace /bin/bash ${bash}/bin/bash
+      substituteInPlace "$i" --replace /bin/amixer ${alsa-utils}/bin/amixer
+
+      # usb kernelmodule s
+      substituteInPlace "$i" --replace /bin/ps ${procps}/bin/ps
+      substituteInPlace "$i" --replace /bin/modinfo ${kmod}/bin/modinfo
+      substituteInPlace "$i" --replace /sbin/lsmod ${kmod}/bin/lsmod
+      substituteInPlace "$i" --replace /sbin/rmmod ${kmod}/bin/rmmod
+      substituteInPlace "$i" --replace /sbin/insmod ${kmod}/bin/insmod
+      substituteInPlace "$i" --replace /usr/bin/strip ${bintools-unwrapped}/bin/strip
+      substituteInPlace "$i" --replace /usr/bin/strings ${bintools-unwrapped}/bin/strings
+    done
+
+    # Because a lot of scripts in scripts/00restricted need to have u+s set
+    # the complete scripts folder will live in /var/lib/nxserver
+    # symlinking scripts/restricted will cause nxexec to fail as a symlink
+    # is "not a folder" (security checks)
+    mv $out/NX/scripts $out/NX/scripts.static
+    ln -s /run/nxserver/scripts $out/NX/scripts
+
+    # we need u+s which can only be done through wrappers
+    mv $out/NX/bin/nxexec $out/NX/bin/nxexec.orig
+    ln -s /run/wrappers/bin/nxexec $out/NX/bin/nxexec
+
+    ### NXCLIENT SETUP BEGIN
+    for i in share/icons/*; do
+      if [[ -d "$i" ]]; then
+        mkdir -p "$out/share/icons/hicolor/$(basename $i)/apps"
+        cp "$i"/* "$out/share/icons/hicolor/$(basename $i)/apps/"
+      fi
+    done
+
+    mkdir $out/share/applications
+    cp share/applnk/player/xdg/*.desktop $out/share/applications/
+    cp share/applnk/client/xdg-mime/*.desktop $out/share/applications/
+
+    mkdir -p $out/share/mime/packages
+    cp share/applnk/client/xdg-mime/*.xml $out/share/mime/packages/
+
+    for i in $out/share/applications/*.desktop; do
+      substituteInPlace "$i" --replace /usr/NX/bin $out/bin
+    done
+  '';
+
+  postFixup = ''
+    # NXSERVER BEGIN
+    makeWrapper $out/NX/scripts.static/etc/nxserver $out/bin/nxserver \
+      --prefix PATH : ${lib.makeBinPath [coreutils gawk]}
+    makeWrapper $out/NX/scripts.static/etc/nxnode $out/bin/nxnode \
+      --prefix PATH : ${lib.makeBinPath [coreutils gawk]}
+
+    for i in nxserver nxnode; do
+      sed 's|-e "/bin/id"|1|g' -i "$out/NX/scripts.static/etc/$i"
+      sed 's|_ID="/bin/id"|_ID="id"|g' -i "$out/NX/scripts.static/etc/$i"
+    done
+
+    # helper function to create an escaped hex string (\\xfe)
+    function tohexstr() {
+      uni2ascii -Bspqa 7 <<< "$1" | tr '[:upper:]' '[:lower:]'
+    }
+
+    # Using the helper function defined above, replace
+    # "/usr/bin/" with "/run/current-system/sw/bin/" in obfuscated
+    # perl files.
+    for i in nxnode/Common/NXShellCommands.pm \
+             nxserver/Common/NXShellCommands.pm \
+             nxnode/NXCommands.pm \
+             nxserver/NXTools.pm; do
+      substituteInPlace "$out/NX/lib/perl/$i" \
+                        --replace "$(tohexstr '/usr/bin/')" \
+                                  "$(tohexstr '/run/current-system/sw/bin/')"
+    done
+
+    patchelf --add-needed libpam.so.0 --add-needed libkrb5.so.3 $out/NX/bin/nxexec.orig
+    patchelf --add-needed libdbus-1.so.3 $out/NX/bin/nxserver.bin
+
+    # NXCLIENT BEGIN
+    makeWrapper $out/bin/nxplayer.bin $out/bin/nxplayer --set NX_SYSTEM $out/NX
+    makeWrapper $out/bin/nxclient.bin $out/bin/nxclient --set NX_SYSTEM $out/NX
+
+    # libnxcau.so needs libpulse.so.0 for audio to work, but doesn't
+    # have a DT_NEEDED entry for it.
+    patchelf --add-needed libpulse.so.0 $out/NX/lib/libnxcau.so
+  '';
+
+  dontBuild = false;
+  dontStrip = true;
+
+  meta = with lib; {
+    description = "NoMachine remote desktop";
+    homepage = "https://www.nomachine.com/";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = {
+      fullName = "NoMachine 7 End-User License Agreement";
+      url = "https://www.nomachine.com/licensing-7";
+      free = false;
+    };
+    maintainers = with maintainers; [ talyz ];
+    platforms = [ "x86_64-linux" "i686-linux" ];
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6cc1d785da15..fea89125bb05 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1092,6 +1092,7 @@ mapAliases ({
   nodejs-12_x = throw "nodejs-12_x has been removed. Use a newer version instead."; # Added 2022-07-04
   nodejs-16_x-openssl_1_1 = throw "nodejs-16_x-openssl_1_1 has been removed."; # Added 2023-02-04
   nologin = throw "'nologin' has been renamed to/replaced by 'shadow'"; # Converted to throw 2022-02-22
+  nomachine-client = nomachine; # Added 2022-02-13
   nomad_1_1 = throw "nomad_1_1 has been removed because it's outdated. Use a a newer version instead"; # Added 2022-05-22
   nordic-polar = throw "nordic-polar was removed on 2021-05-27, now integrated in nordic"; # Added 2021-05-27
   noto-fonts-cjk = noto-fonts-cjk-sans; # Added 2021-12-16
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f4829aa9227a..b38394d814b9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10362,7 +10362,7 @@ with pkgs;
 
   nms = callPackage ../tools/misc/nms { };
 
-  nomachine-client = callPackage ../tools/admin/nomachine-client { };
+  nomachine = callPackage ../tools/admin/nomachine { };
 
   notify-desktop = callPackage ../tools/misc/notify-desktop { };
 
