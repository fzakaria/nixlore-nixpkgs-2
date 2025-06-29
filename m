From: "MrFlacko" <MrFlacko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Protonvpn-GUI fails to connect
Date: Sun, 29 Jun 2025 00:47:19 +0000
Message-ID: <128114.c3016191860@nixpkgs.nixlore.dev>
In-Reply-To: <128114@nixpkgs.nixlore.dev>
References: <128114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128114#issuecomment-3016191860
X-GitHub-Login: MrFlacko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having some problems with base installat ion of protonvpn-gui as well.
Seems I cannot get wireguard protocol to work, have to change the protocol in the app settings to OpenVPN UDP

Once I do this it works but I'm unable to use the features of wireguard

```nix
{ config, pkgs, ... }:
{
  nixpkgs.config.allowUnfree = true;

  # Proton GUI talks to NetworkManager + systemd-resolved
  networking.networkmanager = {
    enable = true;
    dns = "systemd-resolved";
    plugins = [ 
      pkgs.networkmanager-openvpn 
    ];
  };
  services.resolved.enable = true;
  services.dbus.enable = true;

  # Disable reverse-path filtering – without this the tunnel
  # comes up, packets get dropped, the client reconnects forever.
  networking.firewall.checkReversePath = false;

  boot.kernel.sysctl = {
    "net.ipv4.conf.all.rp_filter" = 2;
    "net.ipv4.conf.default.rp_filter" = 2;
  };

  environment.systemPackages = with pkgs; [
    protonvpn-gui
    wireguard-tools
    iptables
    networkmanager-openvpn
  ];

  boot.kernelModules = [ "wireguard" ];

  programs.wireshark.enable = true;
  programs.wireshark.dumpcap.enable = true; 
  programs.wireshark.usbmon.enable  = false; 
}
