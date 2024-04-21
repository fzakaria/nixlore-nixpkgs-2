From: "ryan27996" <ryan27996@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireguard: fail to start peers due dns resolution failure
Date: Sun, 21 Apr 2024 20:49:25 +0000
Message-ID: <260402.c2068193878@nixpkgs.nixlore.dev>
In-Reply-To: <260402@nixpkgs.nixlore.dev>
References: <260402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260402#issuecomment-2068193878
X-GitHub-Login: ryan27996
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disclaimer: I've only been using NixOS for 2 days...

I'm also having this issue on 23.11 on my laptop:
```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.87, NixOS, 23.11 (Tapir), 23.11.6478.bc194f70731c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
```
journalctl --unit wg-quick-wgtest.service 
Apr 20 18:42:21 localhost systemd[1]: Starting wg-quick WireGuard Tunnel - wgtest...
Apr 20 18:42:21 localhost wg-quick-wgtest-start[2356]: Warning: `/nix/store/randomstuff-config-wgtest/wgtest.conf' is world accessible
Apr 20 18:42:21 localhost wg-quick-wgtest-start[2356]: [#] ip link add wgtest type wireguard
Apr 20 18:42:21 localhost wg-quick-wgtest-start[2356]: [#] wg setconf wgtest /dev/fd/63
Apr 20 18:42:21 localhost wg-quick-wgtest-start[2381]: Name or service not known: `wg.example.com:51820'
Apr 20 18:42:21 localhost wg-quick-wgtest-start[2381]: Configuration parsing error
Apr 20 18:42:21 localhost wg-quick-wgtest-start[2356]: [#] ip link delete dev wgtest
Apr 20 18:42:21 localhost systemd[1]: wg-quick-wgtest.service: Main process exited, code=exited, status=1/FAILURE
Apr 20 18:42:21 localhost systemd[1]: wg-quick-wgtest.service: Failed with result 'exit-code'.
Apr 20 18:42:21 localhost systemd[1]: Failed to start wg-quick WireGuard Tunnel - wgtest.
```
The problem could be related to the service being of type "oneshot": [nixos/modules/services/networking/wg-quick.nix](https://github.com/NixOS/nixpkgs/blob/5c24cf2f0a12ad855f444c30b2421d044120c66f/nixos/modules/services/networking/wg-quick.nix#L285)

I'm using the instructions from [https://nixos.wiki/wiki/WireGuard](https://nixos.wiki/wiki/WireGuard)  in the "Setting up WireGuard server/client with wg-quick and dnsmasq"

I fixed it by adding this to my nix config:
```
{ config, pkgs, lib, ... }:

{
  networking.wg-quick.interfaces = { ...
    wgtest = {
      address = [ "REDACTED" "REDACTED"];
      dns = [ "REDACTED" "REDACTED" ];
      privateKeyFile = "/root/wireguard-keys/privkey";

      peers = [
        {
          publicKey = "REDACTED";
          presharedKeyFile = "/root/wireguard-keys/wg_example_com-psk";
          allowedIPs = [ "REDACTED" "REDACTED" ];
          endpoint = "wg.example.com:51820";
          persistentKeepalive = 25;
        }
      ];
    };
  };
  systemd.services.wg-quick-wgtest.serviceConfig = {
    Type = lib.mkForce "exec";
    RestartSec = 1;
    Restart = "on-failure";
  };
}
```

Not sure if that's the 'right' way to fix it, but it works, hope that helps someone!

Would it make sense to update the nix module from oneshot to exec? According to [the systemd docs](https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html#Type=): "It is recommended to use Type=exec for long-running services, as it ensures that process setup errors [...] Also note it is generally not recommended to use idle or oneshot for long-running services."
