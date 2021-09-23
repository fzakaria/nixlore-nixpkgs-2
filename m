From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpaks with `DBusActivatable=true` fail to start through menu
Date: Thu, 23 Sep 2021 00:57:54 +0000
Message-ID: <138956.c925434978@nixpkgs.nixlore.dev>
In-Reply-To: <138956@nixpkgs.nixlore.dev>
References: <138956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138956#issuecomment-925434978
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


this is what i have for now 
i switched to dbus-broker since fedora is using that and it has better logs

it does find the geany service file but it `Failed at step EXEC spawning flatpak: No such file or directory`


if someone wants to try: 

this patch applied to nixos-unstable branch
very rough for now
```diff
diff --git a/nixos/modules/services/desktops/flatpak.nix b/nixos/modules/services/desktops/flatpak.nix
index 7da92cc9f26..868714ce603 100644
--- a/nixos/modules/services/desktops/flatpak.nix
+++ b/nixos/modules/services/desktops/flatpak.nix
@@ -28,11 +28,59 @@ in {
       }
     ];
 
-    environment.systemPackages = [ pkgs.flatpak ];
+    environment.systemPackages = [ pkgs.flatpak pkgs.xdg-dbus-proxy pkgs.dbus-broker ];
 
-    services.dbus.packages = [ pkgs.flatpak ];
+    services.dbus.packages = [ pkgs.flatpak /*"/var/lib/flatpak/exports"*/ ];
 
-    systemd.packages = [ pkgs.flatpak ];
+    systemd.services.dbus-broker = {
+      path = [ pkgs.flatpak ];
+      enable = true;
+      aliases = [ "dbus.service" ];
+      # Don't restart dbus-daemon. Bad things tend to happen if we do.
+      reloadIfChanged = true;
+      restartTriggers = [ "/etc/dbus-1" ];
+      environment = { LD_LIBRARY_PATH = config.system.nssModules.path; };
+    };
+    systemd.user.services.dbus-broker = {
+      path = [ pkgs.flatpak ];
+      enable = true;
+      wantedBy = [ "default.target" ];
+      aliases = [ "dbus.service" ];
+      # Don't restart dbus-daemon. Bad things tend to happen if we do.
+      reloadIfChanged = true;
+      restartTriggers = [ "/etc/dbus-1" ];
+      environment = { LD_LIBRARY_PATH = config.system.nssModules.path; };
+    };
+
+    #systemd.services.dbus = {
+    #  enable = true;
+    #  aliases = [ "dbus.service" ];
+    #};
+    #systemd.user.services.dbus = {
+    #  enable = true;
+    #  aliases = [ "dbus.service" ];
+    #};
+
+    systemd.sockets.dbus = {
+      description = "D-Bus System Message Bus Socket";
+      wantedBy = [ "sockets.target" ];
+      socketConfig = { 
+        ListenStream = "/run/dbus/system_bus_socket";
+      };
+    };
+
+    systemd.user.sockets.dbus = {
+      description = "D-Bus System Message Bus Socket";
+      wantedBy = [ "sockets.target" ];
+      socketConfig = { 
+        ListenStream = "%t/bus";
+        ExecStartPost = "-/run/current-system/systemd/bin/systemctl --user set-environment DBUS_SESSION_BUS_ADDRESS=unix:path=%t/bus";
+      };
+    };
+    #systemd.services.dbus.enable = false;
+    #systemd.user.services.dbus.enable = false;
+
+    systemd.packages = [ pkgs.flatpak pkgs.dbus-broker ];
 
     environment.profiles = [
       "$HOME/.local/share/flatpak/exports"
diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
index d4cacb85694..85eb4350f73 100644
--- a/nixos/modules/services/system/dbus.nix
+++ b/nixos/modules/services/system/dbus.nix
@@ -102,7 +102,7 @@ in
 
     users.groups.messagebus.gid = config.ids.gids.messagebus;
 
-    systemd.packages = [ pkgs.dbus.daemon ];
+    #systemd.packages = [ pkgs.dbus.daemon ];
 
     security.wrappers.dbus-daemon-launch-helper = {
       source = "${pkgs.dbus.daemon}/libexec/dbus-daemon-launch-helper";
diff --git a/pkgs/os-specific/linux/dbus-broker/default.nix b/pkgs/os-specific/linux/dbus-broker/default.nix
index b7e0a6b6158..631c173e1ed 100644
--- a/pkgs/os-specific/linux/dbus-broker/default.nix
+++ b/pkgs/os-specific/linux/dbus-broker/default.nix
@@ -23,6 +23,11 @@ stdenv.mkDerivation rec {
   PKG_CONFIG_SYSTEMD_SYSTEMDUSERUNITDIR = "${placeholder "out"}/lib/systemd/user";
   PKG_CONFIG_SYSTEMD_CATALOGDIR = "${placeholder "out"}/lib/systemd/catalog";
 
+  postPatch = ''
+    substituteInPlace src/launch/launcher.c \
+      --replace "/usr/share/dbus-1" "${dbus.daemon}/share/dbus-1"
+  '';
+
   postInstall = ''
     install -Dm644 $src/README.md $out/share/doc/dbus-broker/README
 
```

```nix
{
  inputs = {
    #nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixpkgs.url = "/home/artturin/nixgits/my-nixpkgs";
    #nixpkgs.url = "path:../nixgits/nixpkgs1";
    #pkgsReview.url = "github:Artturin/nixpkgs/pipewirejackldpath";
    #pkgsReview.url = "path:../nixgits/my-nixpkgs";
  };

  outputs = inputs@{ self, nixpkgs, /*pkgsReview*/ }: {

    nixosConfigurations.vm = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [
        ({ pkgs, ... }: {
          #hardware.video.hidpi.enable = true;
        })
        ({ pkgs, ... }: {
          #disabledModules = [ "services/desktops/pipewire/pipewire.nix" ];
          imports = [
            #"${inputs.pkgsReview}/nixos/modules/services/desktops/pipewire/pipewire.nix"

            #"${inputs.nixpkgs}/nixos/modules/installer/cd-dvd/iso-image.nix"
            #"${inputs.nixpkgs}/nixos/modules/virtualisation/qemu-vm.nix"
            ## For virtualisation settings
            "${inputs.nixpkgs}/nixos/modules/virtualisation/qemu-vm.nix"
            "${inputs.nixpkgs}/nixos/modules/profiles/clone-config.nix"
            "${inputs.nixpkgs}/nixos/modules/installer/cd-dvd/channel.nix"
          ];
          environment.systemPackages = with pkgs; [
            (neovim.override { viAlias = true; vimAlias = true;})
            ranger
            ripgrep
            tree
            #firefox
          ];

          #hardware.pulseaudio.enable = true;

          services.xserver = {
            enable = true;
            #displayManager.lightdm = {
            #  enable = true;
            #};
            displayManager.autoLogin = {
              user = "user";
              enable = true;
            };
            desktopManager.gnome = {
              enable = true;
            };
          };

          environment.gnome.excludePackages = with pkgs.gnome; [
            gnome-weather
            gnome-calendar
            gnome-maps
            gnome-contacts
            gnome-software
            gnome-calculator
            gnome-calendar
            gnome-characters
            gnome-clocks
            gnome-font-viewer
            gnome-logs
            gnome-maps
            gnome-music
            pkgs.gnome-photos
            totem
            epiphany
            geary
            gnome-disk-utility
            seahorse
            sushi
            evince
            cheese
            eog
            baobab
            pkgs.evolution
            gnome-backgrounds
          ];

          services.flatpak.enable = true;
          # Documentation for these is in nixos/modules/virtualisation/qemu-vm.nix
          virtualisation = {
            memorySize = 1024 * 3;
            diskSize = 1024 * 4;
            cores = 8;
          };

          programs = {
            zsh.enable = true;
          };
          environment.etc."zshrc.local" = { source = "${pkgs.grml-zsh-config}/etc/zsh/zshrc"; };

          boot.tmpOnTmpfs = true;
          #boot.tmpOnTmpfsSize = "80%";

          documentation.enable = false;
          users.mutableUsers = false;
          users.defaultUserShell = pkgs.zsh;
          users.users.root = {
            password = "root";
          };
          users.users.user = {
            password = "user";
            isNormalUser = true;
            extraGroups = [ "wheel" ];
          };
        })
      ];
    };
    # So that we can just run 'nix run' instead of
    # 'nix build ".#nixosConfigurations.vm.config.system.build.vm" && ./result/bin/run-nixos-vm'
    defaultPackage.x86_64-linux = self.nixosConfigurations.vm.config.system.build.vm;
    defaultApp.x86_64-linux = {
      type = "app";
      program = "${self.defaultPackage.x86_64-linux}/bin/run-nixos-vm";
    };
  };
}
```
`nix run` to run this vm
