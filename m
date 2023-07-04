From: "br337" <br337@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager + fortisslvpn can no longer connect after update
Date: Tue, 04 Jul 2023 11:41:06 +0000
Message-ID: <231038.c1620088954@nixpkgs.nixlore.dev>
In-Reply-To: <231038@nixpkgs.nixlore.dev>
References: <231038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231038#issuecomment-1620088954
X-GitHub-Login: br337
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then it seems that the problem might lay elsewhere. Any ideas on how to debug this?
```bash
$ cat /etc/ppp/options 
ipcp-accept-remote
```
Logs `journalctl -b -u NetworkManager`:
```
Jul 04 13:28:26 nixos NetworkManager[897670]: INFO:   Connected to gateway.
Jul 04 13:28:26 nixos NetworkManager[897670]: INFO:   Authenticated.
Jul 04 13:28:26 nixos NetworkManager[897670]: INFO:   Remote gateway has allocated a VPN.
Jul 04 13:28:26 nixos pppd[897671]: Plugin /nix/store/7hpjmywg9skxfxl8fyzmjflss67f43w5-NetworkManager-fortisslvpn-gnome-1.4.0/lib/pppd>
Jul 04 13:28:26 nixos NetworkManager[897671]: Plugin /nix/store/7hpjmywg9skxfxl8fyzmjflss67f43w5-NetworkManager-fortisslvpn-gnome-1.4.>
Jul 04 13:28:26 nixos pppd[897671]: pppd 2.5.0 started by root, uid 0
Jul 04 13:28:26 nixos pppd[897671]: Using interface ppp0
Jul 04 13:28:26 nixos NetworkManager[897671]: Using interface ppp0
Jul 04 13:28:26 nixos NetworkManager[897671]: Connect: ppp0 <--> /dev/pts/1
Jul 04 13:28:26 nixos pppd[897671]: Connect: ppp0 <--> /dev/pts/1
Jul 04 13:28:26 nixos NetworkManager[897671]: {/tmp/.LE0G71} {/tmp}
Jul 04 13:28:26 nixos NetworkManager[897671]: {/tmp/.LE0G71} {.LE0G71}
Jul 04 13:28:26 nixos NetworkManager[897670]: INFO:   Got addresses: [192.168.10.98], ns [172.16.80.10, 172.16.67.10]
Jul 04 13:28:26 nixos NetworkManager[897670]: INFO:   Negotiation complete.
Jul 04 13:28:26 nixos NetworkManager[897671]: Failed to create /etc/ppp/resolv.conf: No such file or directory
Jul 04 13:28:26 nixos pppd[897671]: Failed to create /etc/ppp/resolv.conf: No such file or directory
Jul 04 13:28:26 nixos pppd[897671]: local  IP address 192.168.10.98
Jul 04 13:28:26 nixos NetworkManager[897671]: local  IP address 192.168.10.98
Jul 04 13:28:26 nixos NetworkManager[897671]: remote IP address 195.14.205.226
Jul 04 13:28:26 nixos NetworkManager[897671]: primary   DNS address 172.16.80.10
Jul 04 13:28:26 nixos NetworkManager[897671]: secondary DNS address 172.16.67.10
Jul 04 13:28:26 nixos pppd[897671]: remote IP address 195.14.205.226
Jul 04 13:28:26 nixos pppd[897671]: primary   DNS address 172.16.80.10
Jul 04 13:28:26 nixos pppd[897671]: secondary DNS address 172.16.67.10
Jul 04 13:28:26 nixos pppd[897671]: Can't execute /etc/ppp/ip-up: Permission denied
Jul 04 13:28:26 nixos NetworkManager[897671]: Can't execute /etc/ppp/ip-up: Permission denied
Jul 04 13:28:26 nixos NetworkManager[897670]: INFO:   Interface ppp0 is UP.
Jul 04 13:28:26 nixos NetworkManager[897670]: INFO:   Tunnel is up and running.
```
And my `configuration.nix` file:
```nix
  environment.systemPackages = with pkgs; [
    networkmanager-fortisslvpn
  ];
```
Using the following expression in `configuration.nix` yields the same results:
```nix
  networking.networkmanager = {
    enable = true;
    plugins = [
      pkgs.networkmanager-fortisslvpn
    ];
  };
```
Along with system info:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.34, NixOS, 23.05 (Stoat), 23.05.1532.aed4b19d312`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05, nixos-unstable"`
```
I am trying to figure out what else might be causing this problem.

(P.S. IP Addresses have been obfuscated)
