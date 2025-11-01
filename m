From: "3tieto" <3tieto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [SOLVED] mirroredBoots with / on tmpfs build error: Failed to get blkid info (returned 512) for / on tmpfs at /nix/store/<hash>-install-grub.pl line 202
Date: Sat, 01 Nov 2025 13:11:14 +0000
Message-ID: <130125.c3476365153@nixpkgs.nixlore.dev>
In-Reply-To: <130125@nixpkgs.nixlore.dev>
References: <130125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130125#issuecomment-3476365153
X-GitHub-Login: 3tieto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> mirroredBoots works with any number of devices. In the case of my config above, I just wanted to move the boot folder, and the mirroredBoots trick is cheaper than a bind mount.
> 
> So right, in your config you should not have `boot.loader.device` specified. mirroredBoots sort of makes that unnessecary. My suspicion is that it is trying to install in /boot1 and /boot2 because of mirroredBoots, and then also install in /boot dur to the extra `device=`, and since /boot is tmpfs, that breaks.


how to fix this ?
 
```

### Gathering machine facts ###
Pseudo-terminal will not be allocated because stdin is not a terminal.
error:
       … while calling the 'head' builtin
         at /nix/store/xjjq52iwslhz6lbc621a31v0nfdhr5ks-source/lib/attrsets.nix:1696:13:
         1695|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1696|             head values
             |             ^
         1697|           else

       … while evaluating the attribute 'value'
         at /nix/store/xjjq52iwslhz6lbc621a31v0nfdhr5ks-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/xjjq52iwslhz6lbc621a31v0nfdhr5ks-source/nixos/modules/system/activation/top-level.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error:
       Failed assertions:
       - You cannot have duplicated devices in mirroredBoots
```

my config 

```
{ config, lib, pkgs, vars, postBootScript, ... }:
{
  imports = [ ./persistence.nix ];

  boot.initrd.supportedFilesystems = [ "btrfs" ];

  # Script to handle Btrfs snapshots on boot for impermanence
  boot.initrd.postDeviceCommands = pkgs.lib.mkAfter (builtins.readFile postBootScript);

  boot.loader.grub.enable = true;
  boot.loader.grub.mirroredBoots = [{
    path = "/nix/boot";
    devices = [ vars.diskDevice ];
  }];

  fileSystems."/" = {
    device = "/dev/disk/by-label/nixos";
    fsType = "btrfs";
    options = [ "subvol=@root" "compress=zstd" "noatime" ];
  };

  networking.useDHCP = true;
  networking.hostName = vars.srvName;

  # Enable IPv6
  networking.enableIPv6 = true;

  # DNS configuration - Google and Cloudflare
  networking.nameservers = [
    "8.8.8.8"          # Google DNS IPv4
    "8.8.4.4"          # Google DNS IPv4 secondary
    "1.1.1.1"          # Cloudflare DNS IPv4
    "1.0.0.1"          # Cloudflare DNS IPv4 secondary
    "2001:4860:4860::8888"  # Google DNS IPv6
    "2001:4860:4860::8844"  # Google DNS IPv6 secondary
    "2606:4700:4700::1111"  # Cloudflare DNS IPv6
    "2606:4700:4700::1001"  # Cloudflare DNS IPv6 secondary
  ];

  time.timeZone = vars.timezone; # Use timezone from nix-variables.nix
  i18n.defaultLocale = vars.language;
  hardware.enableRedistributableFirmware = true;

  # Disable the default systemd-timesyncd service
  services.timesyncd.enable = lib.mkForce false;

  # Enable ntpd-rs for time synchronization
  services.ntpd-rs = {
    enable = true;
    settings = {
      source = [
        {
          address = "0.pool.ntp.org";
          mode = "pool";
        }
        {
          address = "1.pool.ntp.org";
          mode = "pool";
        }
        {
          address = "2.pool.ntp.org";
          mode = "pool";
        }
      ];
    };
  };

  services.openssh = {
    enable = true;
    settings = {
      PermitRootLogin = "prohibit-password";
      # Enable IPv6 for SSH
      AddressFamily = "any";  # Listen on both IPv4 and IPv6
    };
  };

  # Your SSH public key for root login
  users.users.root.openssh.authorizedKeys.keys = [
    vars.sshPublicKey
  ];

  environment.systemPackages = with pkgs; [ vim git wget mosh ];

  # Configure SSH client to automatically accept new server fingerprints (not recommended for security)
  programs.ssh = {
    extraConfig = ''
      Host *
        StrictHostKeyChecking no
        UserKnownHostsFile /dev/null
    '';
  };

  system.stateVersion = vars.nixosVersion;
}

```
