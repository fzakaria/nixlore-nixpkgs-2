From: "MaxMatti" <MaxMatti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sublime text 4: cannot save files that require sudo (gksudo and pkexec not found)
Date: Sat, 01 Apr 2023 20:34:28 +0000
Message-ID: <224074.c1493110247@nixpkgs.nixlore.dev>
In-Reply-To: <224074@nixpkgs.nixlore.dev>
References: <224074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224074#issuecomment-1493110247
X-GitHub-Login: MaxMatti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks fine to me, but maybe I'm missing something:
![image](https://user-images.githubusercontent.com/1584478/229312306-4153ad0c-3bf5-4d4c-9613-130418309390.png)

`journalctl` output:
```
Apr 01 22:19:40 platte-kiste rtkit-daemon[1878]: Supervising 0 threads of 0 processes of 0 users.
Apr 01 22:19:40 platte-kiste rtkit-daemon[1878]: Supervising 0 threads of 0 processes of 0 users.
Apr 01 22:19:41 platte-kiste sudo[8801]:     root : TTY=pts/0 ; PWD=/home/mstaff ; USER=root ; COMMAND=/tmp/nixos-rebuild.LQim2l/nix/bin/nix-env -p /nix/var/nix/profiles/system --set /nix/store/bxkc1r7s15sfv1akn6z1n8fdhbblnl63-nixos-system-platte-kiste-23.05pre469482.e3652e0735f
Apr 01 22:19:41 platte-kiste sudo[8801]: pam_unix(sudo:session): session opened for user root(uid=0) by (uid=0)
Apr 01 22:19:41 platte-kiste sudo[8801]: pam_unix(sudo:session): session closed for user root
Apr 01 22:19:41 platte-kiste sudo[8804]:     root : TTY=pts/0 ; PWD=/home/mstaff ; USER=root ; COMMAND=/nix/store/bxkc1r7s15sfv1akn6z1n8fdhbblnl63-nixos-system-platte-kiste-23.05pre469482.e3652e0735f/bin/switch-to-configuration switch
Apr 01 22:19:41 platte-kiste sudo[8804]: pam_unix(sudo:session): session opened for user root(uid=0) by (uid=0)
Apr 01 22:19:42 platte-kiste nixos[8805]: switching to system configuration /nix/store/bxkc1r7s15sfv1akn6z1n8fdhbblnl63-nixos-system-platte-kiste-23.05pre469482.e3652e0735f
Apr 01 22:19:42 platte-kiste systemd[1]: Stopped target Local File Systems.
Apr 01 22:19:42 platte-kiste systemd[1]: Stopped target All Network Interfaces (deprecated).
Apr 01 22:19:42 platte-kiste systemd[1]: Stopped target Remote File Systems.
Apr 01 22:19:42 platte-kiste polkitd[1189]: Reloading rules
Apr 01 22:19:42 platte-kiste polkitd[1189]: Collecting garbage unconditionally...
Apr 01 22:19:42 platte-kiste polkitd[1189]: Loading rules from directory /etc/polkit-1/rules.d
Apr 01 22:19:42 platte-kiste polkitd[1189]: Loading rules from directory /run/current-system/sw/share/polkit-1/rules.d
Apr 01 22:19:42 platte-kiste polkitd[1189]: Finished loading, compiling and executing 3 rules
Apr 01 22:19:42 platte-kiste polkitd[1189]: Reloading rules
Apr 01 22:19:42 platte-kiste polkitd[1189]: Collecting garbage unconditionally...
Apr 01 22:19:42 platte-kiste polkitd[1189]: Loading rules from directory /etc/polkit-1/rules.d
Apr 01 22:19:42 platte-kiste polkitd[1189]: Loading rules from directory /run/current-system/sw/share/polkit-1/rules.d
Apr 01 22:19:42 platte-kiste polkitd[1189]: Finished loading, compiling and executing 3 rules
Apr 01 22:19:42 platte-kiste systemd[1]: Reloading requested from client PID 9153 (unit user@1000.service)...
Apr 01 22:19:42 platte-kiste systemd[1]: Reloading.
Apr 01 22:19:42 platte-kiste systemd-timesyncd[873]: Network configuration changed, trying to establish connection.
Apr 01 22:19:43 platte-kiste systemd-timesyncd[873]: Contacted time server 212.18.3.19:123 (0.nixos.pool.ntp.org).
Apr 01 22:19:43 platte-kiste systemd[1]: /etc/systemd/system/cups.socket:5: ListenStream= references a path below legacy directory /var/run/, updating /var/run/cups/cups.sock → /run/cups/cups.sock; please update the unit file accordingly.
Apr 01 22:19:43 platte-kiste su[9170]: Successful su for mstaff by root
Apr 01 22:19:43 platte-kiste su[9170]: pam_unix(su:session): session opened for user mstaff(uid=1000) by (uid=0)
Apr 01 22:19:43 platte-kiste systemd[2113]: Reexecuting requested from client PID 9172 (unit app-kitty-a3dbb6f6217e4b65b574c8019299d923.scope)...
Apr 01 22:19:43 platte-kiste systemd[2113]: Reexecuting.
Apr 01 22:19:43 platte-kiste systemd[2113]: Starting Run user-specific NixOS activation...
Apr 01 22:19:43 platte-kiste nixos-activation-start[9182]: removed '/home/mstaff/.cache/icon-cache.kcache'
Apr 01 22:19:43 platte-kiste nixos-activation-start[9185]: removed '/home/mstaff/.cache/ksycoca5_de_0CcHNxWplrvqL2QXqzYFotB+X3U='
Apr 01 22:19:43 platte-kiste nixos-activation-start[9185]: removed '/home/mstaff/.cache/ksycoca5_de_jkVSSDJUrv75c9IFR2Jflf_xs7s='
Apr 01 22:19:43 platte-kiste nixos-activation-start[9185]: removed '/home/mstaff/.cache/ksycoca5_de_UVgUNLML2GS9gU+vvAbA5qzCEuM='
Apr 01 22:19:43 platte-kiste nixos-activation-start[9185]: removed '/home/mstaff/.cache/ksycoca5_de_wfxVzhpLdUDritiQ_BKh7zxdxt8='
Apr 01 22:19:43 platte-kiste nixos-activation-start[9185]: removed '/home/mstaff/.cache/ksycoca5_de_zBcsEpan9q7aI5y01fft9XXndqk='
Apr 01 22:19:43 platte-kiste nixos-activation-start[9187]: kbuildsycoca5 running...
Apr 01 22:19:43 platte-kiste nfacct.plugin[1567]: heartbeat clock: woke up 532417 microseconds later than expected (can be due to system load or the CLOCK_REALTIME set to the future).
Apr 01 22:19:43 platte-kiste systemd[2113]: Finished Run user-specific NixOS activation.
Apr 01 22:19:43 platte-kiste su[9170]: pam_unix(su:session): session closed for user mstaff
Apr 01 22:19:43 platte-kiste systemd-timesyncd[873]: Network configuration changed, trying to establish connection.
Apr 01 22:19:43 platte-kiste systemd[1]: Reached target Local File Systems.
Apr 01 22:19:43 platte-kiste systemd[1]: Reached target Remote File Systems.
Apr 01 22:19:43 platte-kiste systemd[1]: Forward Password Requests to Plymouth was skipped because of an unmet condition check (ConditionPathExists=/run/plymouth/pid).
Apr 01 22:19:43 platte-kiste systemd-timesyncd[873]: Contacted time server 212.18.3.19:123 (0.nixos.pool.ntp.org).
Apr 01 22:19:43 platte-kiste systemd[1]: Started Thermal Daemon Service.
Apr 01 22:19:43 platte-kiste systemd[1]: Reached target All Network Interfaces (deprecated).
Apr 01 22:19:43 platte-kiste thermald[9213]: [1680380383][MSG]Unsupported cpu model or platform
Apr 01 22:19:43 platte-kiste systemd[1]: Starting Load Kernel Module efi_pstore...
Apr 01 22:19:43 platte-kiste systemd[1]: Rebuild Journal Catalog was skipped because of an unmet condition check (ConditionNeedsUpdate=/var).
Apr 01 22:19:43 platte-kiste systemd[1]: Update is Completed was skipped because no trigger condition checks were met.
Apr 01 22:19:43 platte-kiste systemd[1]: thermald.service: Deactivated successfully.
Apr 01 22:19:43 platte-kiste systemd[1]: modprobe@efi_pstore.service: Deactivated successfully.
Apr 01 22:19:44 platte-kiste systemd[1]: Finished Load Kernel Module efi_pstore.
Apr 01 22:19:44 platte-kiste systemd[1]: Platform Persistent Storage Archival was skipped because of an unmet condition check (ConditionDirectoryNotEmpty=/sys/fs/pstore).
Apr 01 22:19:44 platte-kiste apps.plugin[1569]: heartbeat clock: woke up 532421 microseconds later than expected (can be due to system load or the CLOCK_REALTIME set to the future).
Apr 01 22:19:44 platte-kiste nixos[8805]: finished switching to system configuration /nix/store/bxkc1r7s15sfv1akn6z1n8fdhbblnl63-nixos-system-platte-kiste-23.05pre469482.e3652e0735f
Apr 01 22:19:44 platte-kiste sudo[8804]: pam_unix(sudo:session): session closed for user root
Apr 01 22:19:44 platte-kiste sudo[8201]: pam_unix(sudo:session): session closed for user root
Apr 01 22:19:44 platte-kiste rtkit-daemon[1878]: Supervising 0 threads of 0 processes of 0 users.
Apr 01 22:19:44 platte-kiste rtkit-daemon[1878]: Supervising 0 threads of 0 processes of 0 users.
Apr 01 22:19:45 platte-kiste syncthing[1302]: [MHS5G] 2023/04/01 22:19:45 INFO: quic://0.0.0.0:22000 resolved external address quic://78.47.29.114:22000 (via stun.syncthing.net:3478)
Apr 01 22:20:02 platte-kiste polkit-kde-authentication-agent-1[2317]: Listener adapter polkit_qt_listener_initiate_authentication
Apr 01 22:20:02 platte-kiste polkit-kde-authentication-agent-1[2317]: GSimpleAsyncResult: 0x9274a0
Apr 01 22:20:02 platte-kiste polkit-kde-authentication-agent-1[2317]: polkit_qt_listener_initiate_authentication callback for  0x7fee20003520
Apr 01 22:20:02 platte-kiste polkit-kde-authentication-agent-1[2317]: Initiating authentication
Apr 01 22:20:02 platte-kiste polkit-kde-authentication-agent-1[2317]: Message of action:  "Authentication is needed to run `/run/current-system/sw/bin/touch' as the super user"
Apr 01 22:20:02 platte-kiste polkit-kde-authentication-agent-1[2317]: Action description has been found
Apr 01 22:20:02 platte-kiste polkit-kde-authentication-agent-1[2317]: WinId of the dialog is  33554461 33554461
Apr 01 22:20:02 platte-kiste polkit-kde-authentication-agent-1[2317]: WinId of the shown dialog is  33554461 33554461
Apr 01 22:20:02 platte-kiste polkit-kde-authentication-agent-1[2317]: Trying again
Apr 01 22:20:02 platte-kiste polkit-kde-authentication-agent-1[2317]: REQUEST
Apr 01 22:20:02 platte-kiste polkit-kde-authentication-agent-1[2317]: Request:  "Password: "
Apr 01 22:20:02 platte-kiste polkit-kde-authentication-agent-1[2317]: "Password: "
Apr 01 22:20:09 platte-kiste kglobalaccel5[9261]: Omitting both --window and --windowclass arguments is not recommended
Apr 01 22:20:09 platte-kiste dbus-daemon[2164]: [session uid=1000 pid=2164] Activating via systemd: service name='org.kde.Spectacle' unit='app-org.kde.spectacle.service' requested by ':1.59' (uid=1000 pid=9269 comm="/nix/store/cvq0bhrfwnzcwp817gfrcafjby8838wy-qttool" label="kernel")
Apr 01 22:20:09 platte-kiste systemd[2113]: Starting Spectacle screenshot capture utility...
Apr 01 22:20:09 platte-kiste systemd[2113]: Started /nix/store/cvq0bhrfwnzcwp817gfrcafjby8838wy-qttools-5.15.8-bin/bin/qdbus.
Apr 01 22:20:09 platte-kiste dbus-daemon[2164]: [session uid=1000 pid=2164] Successfully activated service 'org.kde.Spectacle'
Apr 01 22:20:09 platte-kiste systemd[2113]: Started Spectacle screenshot capture utility.
Apr 01 22:20:14 platte-kiste kwin_x11[2251]: kwin_core: XCB error: 3 (BadWindow), sequence: 63999, resource id: 65011725, major code: 129 (SHAPE), minor code: 6 (Input)
Apr 01 22:20:15 platte-kiste plasmashell[2298]: Could not find the Plasmoid for Plasma::FrameSvgItem(0x41d50b0) QQmlContext(0x36efc00) QUrl("file:///nix/store/mjbqrx5bqlcna8j2gcrqfly20w7vddiq-plasma-workspace-5.27.3/share/plasma/plasmoids/org.kde.plasma.notifications/contents/ui/global/Globals.qml")
Apr 01 22:20:15 platte-kiste plasmashell[2298]: Could not find the Plasmoid for Plasma::FrameSvgItem(0x41d50b0) QQmlContext(0x36efc00) QUrl("file:///nix/store/mjbqrx5bqlcna8j2gcrqfly20w7vddiq-plasma-workspace-5.27.3/share/plasma/plasmoids/org.kde.plasma.notifications/contents/ui/global/Globals.qml")
Apr 01 22:20:15 platte-kiste plasmashell[2298]: Could not find the Plasmoid for Plasma::FrameSvgItem(0x4690ed0) QQmlContext(0x36efc00) QUrl("file:///nix/store/mjbqrx5bqlcna8j2gcrqfly20w7vddiq-plasma-workspace-5.27.3/share/plasma/plasmoids/org.kde.plasma.notifications/contents/ui/global/Globals.qml")
Apr 01 22:20:15 platte-kiste plasmashell[2298]: Could not find the Plasmoid for Plasma::FrameSvgItem(0x4690ed0) QQmlContext(0x36efc00) QUrl("file:///nix/store/mjbqrx5bqlcna8j2gcrqfly20w7vddiq-plasma-workspace-5.27.3/share/plasma/plasmoids/org.kde.plasma.notifications/contents/ui/global/Globals.qml")
Apr 01 22:20:15 platte-kiste plasmashell[9302]: kf.coreaddons: Expected a KPluginFactory, got a KIOPluginForMetaData
Apr 01 22:20:17 platte-kiste polkit-kde-authentication-agent-1[2317]: Dialog accepted
Apr 01 22:20:17 platte-kiste polkit-kde-authentication-agent-1[2317]: COMPLETED
Apr 01 22:20:17 platte-kiste polkit-kde-authentication-agent-1[2317]: Completed:  true
Apr 01 22:20:17 platte-kiste polkit-kde-authentication-agent-1[2317]: Finishing obtaining privileges
Apr 01 22:20:17 platte-kiste polkit-kde-authentication-agent-1[2317]: Listener adapter polkit_qt_listener_initiate_authentication_finish
Apr 01 22:20:17 platte-kiste polkit-kde-authentication-agent-1[2317]: polkit_qt_listener_initiate_authentication_finish callback for  0x7fee20003520
Apr 01 22:20:17 platte-kiste polkitd[1189]: Operator of unix-session:2 successfully authenticated as unix-user:mstaff to gain ONE-SHOT authorization for action org.freedesktop.policykit.exec for unix-process:3200:25060 [/run/current-system/sw/bin/zsh] (owned by unix-user:mstaff)
Apr 01 22:20:17 platte-kiste polkit-kde-authentication-agent-1[2317]: Finish obtain authorization: true
Apr 01 22:20:17 platte-kiste pkexec[9253]: pam_unix(polkit-1:session): session opened for user root(uid=0) by (uid=1000)
Apr 01 22:20:17 platte-kiste pkexec[9253]: mstaff: Executing command [USER=root] [TTY=/dev/pts/0] [CWD=/home/mstaff] [COMMAND=/run/current-system/sw/bin/touch /etc/nixos/configuration.nix]
Apr 01 22:20:17 platte-kiste kwin_x11[2251]: kwin_core: XCB error: 152 (BadDamage), sequence: 1193, resource id: 25180808, major code: 143 (DAMAGE), minor code: 3 (Subtract)
```
contents of `/etc/nixos/configuration.nix`
```nix
# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 10;
  boot.loader.systemd-boot.editor = false;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.efi.efiSysMountPoint = "/boot/efi";

  # Setup keyfile
  boot.initrd.secrets = {
    "/crypto_keyfile.bin" = null;
  };

  # Enable swap on luks
  boot.initrd.luks.devices."luks-[...]".device = "/dev/disk/by-uuid/[...]";
  boot.initrd.luks.devices."luks-[...]".keyFile = "/crypto_keyfile.bin";

  boot.initrd.systemd.enable = true;
  boot.plymouth.enable = true;
  boot.plymouth.theme = "breeze";

  networking.hostName = "platte-kiste"; # Define your hostname.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  # networking.networkmanager = {
  #   enable = true;
  #   unmanaged = [ "*" "except:type:wwan" "except:type:gsm" ];
  #   wifi.backend = "wpa_supplicant";
  # };
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Europe/Berlin";

  # Select internationalisation properties.
  i18n.defaultLocale = "de_DE.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "de_DE.UTF-8";
    LC_IDENTIFICATION = "de_DE.UTF-8";
    LC_MEASUREMENT = "de_DE.UTF-8";
    LC_MONETARY = "de_DE.UTF-8";
    LC_NAME = "de_DE.UTF-8";
    LC_NUMERIC = "de_DE.UTF-8";
    LC_PAPER = "de_DE.UTF-8";
    LC_TELEPHONE = "de_DE.UTF-8";
    LC_TIME = "de_DE.UTF-8";
  };

  services.netdata = {
    enable = true;
    config = {
      global = {
        "update every" = 1;
      };
      ml = {
        "enabled" = "yes";
      };
    };
  };

  # Enable the X11 windowing system.
  services.xserver.enable = true;

  # Enable the KDE Plasma Desktop Environment.
  services.xserver.displayManager.sddm.enable = true;
  services.xserver.desktopManager.plasma5.enable = true;

  # Configure keymap in X11
  services.xserver = {
    layout = "de";
    xkbVariant = "nodeadkeys";
  };

  # Configure console keymap
  console.keyMap = "de-latin1-nodeadkeys";

  # Enable CUPS to print documents.
  services.printing.enable = true;
  services.printing.drivers = [ pkgs.gutenprint pkgs.gutenprintBin pkgs.cups-bjnp pkgs.cnijfilter2 ];

  hardware.bluetooth.enable = true;

  # Enable sound with pipewire.
  sound.enable = true;
  hardware.pulseaudio.enable = false;
  security.rtkit.enable = true;
  security.sudo.wheelNeedsPassword = false; # added today, was not present while creating the bugreport, but doesn't seem to impact this as the bug still occurs
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };

  services.syncthing = {
    enable = true;
    user = "mstaff";
    dataDir = "[...]";
    configDir = "[...]";
  };

  services.power-profiles-daemon.enable = false;
  services.thermald.enable = true;
  services.tlp = {
    enable = true;
    settings = {
      CPU_BOOST_ON_AC = 1;
      CPU_BOOST_ON_BAT = 0;
      CPU_SCALING_GOVERNOR_ON_AC = "performance";
      CPU_SCALING_GOVERNOR_ON_BAT = "powersave";
      START_CHARGE_THRESH_BAT0 = 90;
      STOP_CHARGE_THRESH_BAT0 = 97;
      RUNTIME_PM_ON_BAT = "auto";
    };
  };

  # Enable touchpad support (enabled default in most desktopManager).
  services.xserver.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.mstaff = {
    isNormalUser = true;
    description = "Max Staff";
    extraGroups = [ "cups" "networkmanager" "wheel" ];
    shell = pkgs.zsh;
    packages = with pkgs; [
      ark
      chromedriver
      chromium
      discord
      firefox

      helvum
      kate
      kcalc
      keepassxc
      kitty

      libreoffice-qt
      hunspell
      hunspellDicts.de_DE

      meshlab
      pavucontrol
      pipenv
      python3
      sublime4
      sublime-merge
      tdesktop
      teamspeak_client
      thefuck
      thunderbird
      zoom
    ];
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    bash
    btrfs-progs
    git
    git-lfs
    gparted
    htop
    nano

    plymouth
    breeze-plymouth

    progress
    ripgrep
    tmux
    vim
    wget
    zsh
  ];

  programs.zsh = {
    enable = true;
    ohMyZsh = {
      enable = true;
      plugins = [ "git" "thefuck" "ssh-agent" ];
      theme = "bira";
    };
  };
  programs.usbtop.enable = true;

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  services.openssh.enable = true;

  networking.firewall.enable = true;
  # Open ports in the firewall.
  networking.firewall.allowedTCPPorts = [ 22 8384 22000 ];
  networking.firewall.allowedUDPPorts = [ 22000 21027 ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  zramSwap = {
    enable = true;
    algorithm = "zstd";
  };

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "22.11"; # Did you read the comment?
  system.autoUpgrade.enable = true;

}
```
contents of `/etc/nixos/hardware-configuration.nix`
```nix
# Do not modify this file!  It was generated by ‘nixos-generate-config’
# and may be overwritten by future invocations.  Please make changes
# to /etc/nixos/configuration.nix instead.
{ config, lib, pkgs, modulesPath, ... }:

{
  imports =
    [ (modulesPath + "/installer/scan/not-detected.nix")
    ];

  boot.initrd.availableKernelModules = [ "nvme" "xhci_pci" "usb_storage" "sd_mod" "rtsx_pci_sdmmc" ];
  boot.initrd.kernelModules = [ ];
  boot.kernelParams = [ "quiet" ];
  boot.kernelPackages = pkgs.linuxPackages_latest;
  boot.kernelModules = [ "coretemp" "kvm-amd" ];
  boot.extraModulePackages = [ ];

  powerManagement.cpuFreqGovernor = "powersave";
  powerManagement.powertop.enable = true;

  services.thermald.enable = true;

  fileSystems."/" =
    { device = "/dev/disk/by-uuid/[...]";
      fsType = "ext4";
    };

  boot.initrd.luks.devices."luks-[...]".device = "/dev/disk/by-uuid/[...]";

  fileSystems."/boot/efi" =
    { device = "/dev/disk/by-uuid/[...]";
      fsType = "vfat";
    };

  swapDevices =
    [ { device = "/dev/disk/by-uuid/[...]"; }
    ];

  # Enables DHCP on each ethernet and wireless interface. In case of scripted networking
  # (the default) this is the recommended approach. When using systemd-networkd it's
  # still possible to use this option, but it's recommended to use it in conjunction
  # with explicit per-interface declarations with `networking.interfaces.<interface>.useDHCP`.
  networking.useDHCP = lib.mkDefault true;
  # networking.interfaces.enp2s0.useDHCP = lib.mkDefault true;

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
  hardware.enableAllFirmware = true;
  hardware.firmware = [ ];
}
```
