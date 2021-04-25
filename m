From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot forward ports; iptables does not recognize `--to-destination` option
Date: Sun, 25 Apr 2021 17:53:33 +0000
Message-ID: <120069.c826362834@nixpkgs.nixlore.dev>
In-Reply-To: <120069@nixpkgs.nixlore.dev>
References: <120069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120069#issuecomment-826362834
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I switched to not using the hardened kernel package and seems to not have made a difference. I did reboot to and reapply the config to forward ports, but I get the same error.
```
Apr 25 13:40:37 cmp-nix1 systemd[1]: Reloading Firewall.
Apr 25 13:40:41 cmp-nix1 firewall-reload[16462]: iptables v1.8.5 (legacy): unknown option "--to-destination"
Apr 25 13:40:41 cmp-nix1 firewall-reload[16462]: Try `iptables -h' or 'iptables --help' for more information.
Apr 25 13:40:41 cmp-nix1 firewall-reload[16303]: Failed to reload firewall... Stopping
Apr 25 13:40:42 cmp-nix1 systemd[1]: firewall.service: Control process exited, code=exited, status=1/FAILURE
Apr 25 13:40:42 cmp-nix1 systemd[1]: Reload failed for Firewall.
Apr 25 13:41:14 cmp-nix1 systemd[1]: Reloading Firewall.
Apr 25 13:41:15 cmp-nix1 firewall-reload[16740]: iptables: Bad rule (does a matching rule exist in that chain?).
Apr 25 13:41:15 cmp-nix1 firewall-reload[16741]: iptables: Bad rule (does a matching rule exist in that chain?).
Apr 25 13:41:18 cmp-nix1 systemd[1]: Reloaded Firewall.
-- Reboot --
Apr 25 13:41:55 cmp-nix1 systemd[1]: Starting Firewall...
Apr 25 13:41:57 cmp-nix1 systemd[1]: Finished Firewall.
Apr 25 13:45:00 cmp-nix1 systemd[1]: Reloading Firewall.
Apr 25 13:45:03 cmp-nix1 firewall-reload[2416]: iptables v1.8.5 (legacy): unknown option "--to-destination"
Apr 25 13:45:03 cmp-nix1 firewall-reload[2416]: Try `iptables -h' or 'iptables --help' for more information.
Apr 25 13:45:03 cmp-nix1 firewall-reload[2256]: Failed to reload firewall... Stopping
Apr 25 13:45:03 cmp-nix1 systemd[1]: firewall.service: Control process exited, code=exited, status=1/FAILURE
Apr 25 13:45:03 cmp-nix1 systemd[1]: Reload failed for Firewall.
```
Following is my full `configuration.nix`.  I'm posting it cause last time it was the kernel module I needed and what I had posted would never have shown that. Maybe someone can see something obviously wrong with my config.
```# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  nixpkgs.config.allowUnfree = true;

  boot.kernel.sysctl."net.ipv4.ip_forward" = 1;
  boot.kernel.sysctl."net.core.default_qdisc" = "cake";
  boot.kernel.sysctl."net.ipv4.tcp_ecn" = 1;
  boot.kernel.sysctl."net.ipv4.tcp_sack" = 1;
  boot.kernel.sysctl."net.ipv4.tcp_dsack" = 1;
  #boot.kernel.sysctl."net.ipv6.conf.all.forwarding" = 1;

  networking = {
    hostName = "cmp-nix1"; # Define your hostname.
    wireless.enable = false;  # Enables wireless support via wpa_supplicant.
    useDHCP = false; # Disabled because it's on each interface

    bridges = {
      br0.interfaces = ["enp2s0" "enp3s0" "enp4s0"];
    };

    interfaces = {
      # WAN Port
      enp1s0.useDHCP = true;

      # LAN Port
      br0 = {
        useDHCP = false;
        ipv4 = {
          addresses = [
            { address = "192.168.3.1"; prefixLength = 24;}
          ];
        };
      };
    };

    nat = {
      enable = true;
      externalInterface = "enp1s0";
      #externalInterface = "enp2s0";
      internalInterfaces  = [ "br0" "tailscale0" ];
      forwardPorts = [{ sourcePort = 13443; destination = "192.168.3.10:13443"; proto = "tcp"; }];
    };

    firewall = { 
      allowPing = true;
      allowedTCPPorts = [ 22 13443 ];
      allowedUDPPorts = [ 41641 ];
      interfaces = {
        enp1s0 = {
          allowedTCPPorts = [ 13443 ];
          allowedUDPPorts = [ ];
        };
        br0 = {
          allowedTCPPorts = [ 53 80 443 13443 8443 8080 8880 8843 6789 ];
          allowedUDPPorts = [ 53 3478 10001 ];
          allowedUDPPortRanges = [ { from = 67; to = 68; }];
        };
      };
        extraPackages = [ pkgs.iproute ];
        extraCommands = ''
    iptables -A FORWARD -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT
    iptables -A FORWARD -i br0 -o enp1s0 -j ACCEPT
    tc qdisc replace dev enp1s0 root cake besteffort autorate-ingress bandwidth 1000mbit lan ingress dual-dsthost ethernet
    # tc qdisc replace dev br0 root cake besteffort autorate-ingress bandwidth 1000mbit lan dual-dsthost ethernet
    # tc qdisc add dev enp1s0 handle 1: root cake besteffort autorate-ingress bandwidth $BANDWIDTH internet ingress dual-dsthost ethernet
    '';
        extraStopCommands = ''
    iptables -D FORWARD -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT || true
    iptables -D FORWARD -i br0 -o enp1s0 -j ACCEPT || true
    '';
    };
  };


  services.tailscale.enable = true;

  services.dhcpd4 = {
    enable = true;
    #authoritative = true;
    interfaces = [ "br0" ];
    machines = [
    <snip>
    ];
    extraConfig = ''
subnet 192.168.3.0 netmask 255.255.255.0 {
	range 192.168.3.100 192.168.3.199;
	option routers 192.168.3.1;
	option domain-name-servers 192.168.3.1;
	option broadcast-address 192.168.3.255;
}
'';
  };
  services.bind = {
    enable = true;
    cacheNetworks = [
      "127.0.0.0/24"
      "192.168.3.0/24"
      "1.1.1.1/32" 
      "1.0.0.1/32" 
    ];
    #listenOn = ["enp2s0"];
    #listenOnIpv6 = ["enp2s0"];
    forwarders = [
      "1.1.1.1"
      "1.0.0.1"
    ];
#    extraOptions = ''
#recursion yes;
#allow-recursion { cachenetworks; };
#'';
  };
  services.unifi = {
    enable = true;
    openPorts = false;
  };


  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";
  console = {
    font = "Lat2-Terminus16";
    keyMap = "us";
  };

  # Set your time zone.
  time.timeZone = "America/New_York";

  services.chrony.enable = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    wget vim inetutils traceroute
  ];

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  #   pinentryFlavor = "gnome3";
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  services.openssh.enable = true;
  services.openssh.passwordAuthentication = false;
  services.openssh.challengeResponseAuthentication = false;
  services.openssh.permitRootLogin = "no";

  # Open ports in the firewall.

  # Enable CUPS to print documents.
  services.printing.enable = false;

  # Enable sound.
  # sound.enable = true;
  # hardware.pulseaudio.enable = true;

  # Enable the X11 windowing system.
  services.xserver.enable = false;
  # services.xserver.layout = "us";
  # services.xserver.xkbOptions = "eurosign:e";

  # Enable touchpad support.
  services.xserver.libinput.enable = false;

  # Enable the KDE Desktop Environment.
  services.xserver.displayManager.sddm.enable = false;
  services.xserver.desktopManager.plasma5.enable = false;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.cmp = {
    isNormalUser = true;
    extraGroups = [ "wheel" ]; # Enable ‘sudo’ for the user.
    openssh.authorizedKeys.keys = [
    <snip>
    ];
  };

  # Security Settings from secure profile in nixos repo
  #boot.kernelPackages = pkgs.linuxPackages_hardened;

  # environment.memoryAllocator.provider = "scudo";
  # environment.variables.SCUDO_OPTIONS = "ZeroContents=1";

  security.hideProcessInformation = true;
  security.lockKernelModules = true;
  security.protectKernelImage = true;
  security.allowSimultaneousMultithreading = false;
  security.forcePageTableIsolation = true;
  security.virtualisation.flushL1DataCache = "always";
  security.apparmor.enable = true;
  boot.kernelParams = [
    # Slab/slub sanity checks, redzoning, and poisoning
    "slub_debug=FZP"

    # Overwrite free'd memory
    "page_poison=1"

    # Enable page allocator randomization
    "page_alloc.shuffle=1"
  ];
  boot.kernelModules = [
    "sch_cake"
    "ipt_mark"
    "iptable_nat"
    "iptable_filter"
  ];
  boot.blacklistedKernelModules = [
    # Obscure network protocols
    "ax25"
    "netrom"
    "rose"

    # Old or rare or insufficiently audited filesystems
    "adfs"
    "affs"
    "bfs"
    "befs"
    "cramfs"
    "efs"
    "erofs"
    "exofs"
    "freevxfs"
    "f2fs"
    "hfs"
    "hpfs"
    "jfs"
    "minix"
    "nilfs2"
    "qnx4"
    "qnx6"
    "sysv"
    "ufs"
  ];
  # Restrict ptrace() usage to processes with a pre-defined relationship
  # (e.g., parent/child)
  boot.kernel.sysctl."kernel.yama.ptrace_scope" = "1";

  # Hide kptrs even for processes with CAP_SYSLOG
  boot.kernel.sysctl."kernel.kptr_restrict" = "2";

  # Disable bpf() JIT (to eliminate spray attacks)
  boot.kernel.sysctl."net.core.bpf_jit_enable" = false;

  # Disable ftrace debugging
  boot.kernel.sysctl."kernel.ftrace_enabled" = false;

  # Enable strict reverse path filtering (that is, do not attempt to route
  # packets that "obviously" do not belong to the iface's network; dropped
  # packets are logged as martians).
  boot.kernel.sysctl."net.ipv4.conf.all.log_martians" = true;
  boot.kernel.sysctl."net.ipv4.conf.all.rp_filter" = "1";
  boot.kernel.sysctl."net.ipv4.conf.default.log_martians" = true;
  boot.kernel.sysctl."net.ipv4.conf.default.rp_filter" = "1";

  # Ignore broadcast ICMP (mitigate SMURF)
  boot.kernel.sysctl."net.ipv4.icmp_echo_ignore_broadcasts" = true;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "20.03"; # Did you read the comment?

}

```
