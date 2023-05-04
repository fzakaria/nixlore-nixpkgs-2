From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: (request for new functionality) Additional network manager options inside /etc/nixos/configuration.nix
Date: Thu, 04 May 2023 12:04:07 +0000
Message-ID: <229885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229885
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Can't disable IPv6 in declarative way on NixOS unstable

### Steps To Reproduce
```
[kamil@nixos:~] ip link
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN mode DEFAULT group default qlen 1000
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
2: wlp2s0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc noqueue state UP mode DORMANT group default qlen 1000
    link/ether 18:56:80:f2:25:a1 brd ff:ff:ff:ff:ff:ff
3: enp0s31f6: <NO-CARRIER,BROADCAST,MULTICAST,UP> mtu 1500 qdisc fq_codel state DOWN mode DEFAULT group default qlen 1000
    link/ether e4:b9:7a:66:3c:b1 brd ff:ff:ff:ff:ff:ff
4: docker0: <NO-CARRIER,BROADCAST,MULTICAST,UP> mtu 1500 qdisc noqueue state DOWN mode DEFAULT group default 
    link/ether 02:42:3e:5a:a3:25 brd ff:ff:ff:ff:ff:ff

[kamil@nixos:~] ss -tulpen
Netid            State             Recv-Q            Send-Q                                            Local Address:Port                       Peer Address:Port           Process           
udp              UNCONN            0                 0                            [fe80::2ad3:3539:f07a:1aa2]%wlp2s0:546                                [::]:*               ino:35446 sk:1 cgroup:/system.slice/NetworkManager.service v6only:1 <->

[kamil@nixos:~] cat /proc/sys/net/ipv6/conf/enp0s31f6/disable_ipv6 
0
[kamil@nixos:~] cat /proc/sys/net/ipv6/conf/wlp2s0/disable_ipv6 
0
[kamil@nixos:~] cat /proc/sys/net/ipv6/conf/lo/disable_ipv6 
0

[kamil@nixos:~] ip a s
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN group default qlen 1000
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
    inet 127.0.0.1/8 scope host lo
       valid_lft forever preferred_lft forever
    inet6 ::1/128 scope host 
       valid_lft forever preferred_lft forever
2: wlp2s0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc noqueue state UP group default qlen 1000
    link/ether 18:56:80:f2:25:a1 brd ff:ff:ff:ff:ff:ff
    inet 192.168.1.24/24 brd 192.168.1.255 scope global dynamic noprefixroute wlp2s0
       valid_lft 86281sec preferred_lft 86281sec
    inet6 2a02:a314:854b:db00:f932:e98a:6ada:287/64 scope global dynamic noprefixroute 
       valid_lft 910221sec preferred_lft 305421sec
    inet6 fe80::2ad3:3539:f07a:1aa2/64 scope link noprefixroute 
       valid_lft forever preferred_lft forever
3: enp0s31f6: <NO-CARRIER,BROADCAST,MULTICAST,UP> mtu 1500 qdisc fq_codel state DOWN group default qlen 1000
    link/ether e4:b9:7a:66:3c:b1 brd ff:ff:ff:ff:ff:ff
4: docker0: <NO-CARRIER,BROADCAST,MULTICAST,UP> mtu 1500 qdisc noqueue state DOWN group default 
    link/ether 02:42:3e:5a:a3:25 brd ff:ff:ff:ff:ff:ff
    inet 172.17.0.1/16 brd 172.17.255.255 scope global docker0
       valid_lft forever preferred_lft forever

[kamil@nixos:~] nmcli connection modify UPCCD52E8F ipv6.method ignore

[kamil@nixos:~] systemctl restart NetworkManager
[kamil@nixos:~] ip a s
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN group default qlen 1000
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
    inet 127.0.0.1/8 scope host lo
       valid_lft forever preferred_lft forever
    inet6 ::1/128 scope host 
       valid_lft forever preferred_lft forever
2: wlp2s0: <NO-CARRIER,BROADCAST,MULTICAST,UP> mtu 1500 qdisc noqueue state DOWN group default qlen 1000
    link/ether 02:4a:89:cb:1e:32 brd ff:ff:ff:ff:ff:ff permaddr 18:56:80:f2:25:a1
3: enp0s31f6: <NO-CARRIER,BROADCAST,MULTICAST,UP> mtu 1500 qdisc fq_codel state DOWN group default qlen 1000
    link/ether e4:b9:7a:66:3c:b1 brd ff:ff:ff:ff:ff:ff
4: docker0: <NO-CARRIER,BROADCAST,MULTICAST,UP> mtu 1500 qdisc noqueue state DOWN group default 
    link/ether 02:42:3e:5a:a3:25 brd ff:ff:ff:ff:ff:ff
    inet 172.17.0.1/16 brd 172.17.255.255 scope global docker0
       valid_lft forever preferred_lft forever

[kamil@nixos:~] ss -tulpen
Netid              State              Recv-Q              Send-Q                           Local Address:Port                             Peer Address:Port              Process    
```
### Expected behavior
ipv6 should be disabled. There should be more available options for network manager inside /etc/nixos/configuration.conf

### Additional context
my /etc/nixos/configuration.conf file
```
[kamil@nixos:~] cat /etc/nixos/configuration.nix 
{ config, pkgs, ... }:

{
  system.stateVersion = "22.11";

  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];
  
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.efi.efiSysMountPoint = "/boot/efi";
  boot.kernel.sysctl."net.ipv6.conf.enp0s31f6.disable_ipv6" = true;
  boot.kernel.sysctl."net.ipv6.conf.wlp2s0.disable_ipv6" = true;
  boot.kernel.sysctl."net.ipv6.conf.lo.disable_ipv6" = true;
  boot.kernel.sysctl."net.ipv6.conf.docker0.disable_ipv6" = true;
  boot.tmp.cleanOnBoot = true;
  boot.plymouth.enable = true;
  boot.initrd.secrets = {
    "/crypto_keyfile.bin" = null;
  };

  hardware.bluetooth.enable = false;
  hardware.bluetooth.powerOnBoot = false;  

  networking.networkmanager.enable = true;
  networking.tempAddresses = "disabled";
  networking.hostName = "nixos";
  networking.enableIPv6 = false;
  networking.firewall = {
    enable = true;
    allowPing = false;
    logRefusedConnections = true;
  };

  time.timeZone = "Europe/Warsaw";

  i18n.defaultLocale = "en_GB.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "pl_PL.UTF-8";
    LC_IDENTIFICATION = "pl_PL.UTF-8";
    LC_MEASUREMENT = "pl_PL.UTF-8";
    LC_MONETARY = "pl_PL.UTF-8";
    LC_NAME = "pl_PL.UTF-8";
    LC_NUMERIC = "pl_PL.UTF-8";
    LC_PAPER = "pl_PL.UTF-8";
    LC_TELEPHONE = "pl_PL.UTF-8";
    LC_TIME = "pl_PL.UTF-8";
  };

  # Configure console keymap
  console.keyMap = "pl2";

  # Terminal
  environment.variables.EDITOR = "vim";
  environment.sessionVariables = { 
     TERMINAL = "gnome-terminal";
     MOZ_ENABLE_WAYLAND = "1";
  };

  sound.enable = true;

  hardware.pulseaudio.enable = false;

  security.rtkit.enable = true;
  
  users.users.kamil = {
    description = "Kamil";
    isNormalUser = true;
    extraGroups = [ "networkmanager" "wheel" "wireshark" "docker" "dumpcap" "libvirtd" "qemu-libvirtd" "kvm" ];
    packages = with pkgs; [ 
      firefox 
    ];
  };

  users.defaultUserShell = "/run/current-system/sw/bin/bash";

  services.xserver.enable = true;
  services.xserver.excludePackages = [ pkgs.xterm ];
  services.xserver.desktopManager.xterm.enable = false;
  services.xserver.displayManager.gdm.enable = true;
  services.xserver.desktopManager.gnome.enable = true;
  services.xserver.displayManager.autoLogin.enable = true;
  services.xserver.displayManager.autoLogin.user = "nix";
  services.gnome.core-utilities.enable = false;
  services.printing.enable = false;
  # Power management
  services.upower.enable = true;
  services.power-profiles-daemon.enable = true;
  # Avahi
  services.avahi.enable = false;
  services.avahi.openFirewall = false;
  # Openssh
  services.openssh.enable = false;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };
  services.xserver = {
    layout = "pl";
    xkbVariant = "";
  };

  systemd.services."getty@tty1".enable = false;
  systemd.services."autovt@tty1".enable = false;

  virtualisation.containers.enable = true;
  virtualisation.docker.enable = true;
  virtualisation.docker.rootless.package = true;
  virtualisation.libvirtd.enable = true;
  virtualisation.libvirtd.qemu.runAsRoot = false;

  programs.wireshark.enable = true;
  programs.bash.enableCompletion = true;
  programs.bash.promptInit=''
   PS1="[\u@\H:\w\[$(tput sgr0)\]] "
  '';

  nixpkgs.config.allowUnfree = true;

  environment.shellAliases = {
    "wireshark" = "QT_STYLE_OVERRIDE=Adwaita-Dark wireshark";
  };
  environment.systemPackages = with pkgs; [
    aide
    gnome.gnome-terminal 
    gnome.nautilus 
    gnome.eog 
    evince
    gnome.gnome-tweaks
    gnome.gnome-calculator
    gnomeExtensions.no-overview 
    gnomeExtensions.dash-to-dock
    gnomeExtensions.hide-activities-button
    ansible 
    terraform
    keepassxc 
    calibre 
    obsidian 
    krita
    vim 
    git 
    lsof
    strace
    vscodium
    ntfs3g
    curl 
    wget
    iptables
    wireshark
    docker 
    libvirt
    virt-manager
    virt-viewer
    qemu 
    docker
    xorriso
    libreoffice-qt
  ];
 
  environment.gnome.excludePackages = with pkgs; [
    gnome-tour
  ];  


}
```
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[kamil@nixos:~] nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.26, NixOS, 23.05 (Stoat), 23.05pre480050.1a411f23ba2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/229885
