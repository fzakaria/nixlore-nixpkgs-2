From: "pio2398" <pio2398@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use of custom home option in transmission result failed to set up mount namespacing error
Date: Thu, 25 Aug 2022 07:21:03 +0000
Message-ID: <183429.c1226874819@nixpkgs.nixlore.dev>
In-Reply-To: <183429@nixpkgs.nixlore.dev>
References: <183429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183429#issuecomment-1226874819
X-GitHub-Login: pio2398
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@badcold : I am changing only home property. My whole config:
```
{ config, pkgs, lib, ... }:
{
    services.transmission = {
        enable = true;
        openPeerPorts = true;
        home = "/mnt/storage-a/media/transmission";
    };
}
```
I thing this is valid configuration. 

Output with --show-trace don't add anything interesting in my opinion:
```
building Nix...
building the system configuration...
leaving systemd-boot 250.4 in place (250.4 is not newer)
stopping the following units: systemd-sysctl.service
NOT restarting the following changed units: systemd-fsck@dev-disk-by\x2duuid-1670\x2dFA92.service
activating the configuration...
setting up /etc...
reloading user units for borg...
reloading user units for piotrek...
setting up tmpfiles
reloading the following units: apparmor.service, dbus.service, firewall.service
starting the following units: systemd-sysctl.service
warning: the following units failed: transmission.service

× transmission.service - Transmission BitTorrent Service
     Loaded: loaded (/etc/systemd/system/transmission.service; enabled; vendor preset: enabled)
     Active: failed (Result: exit-code) since Thu 2022-08-25 07:19:28 UTC; 2s ago
    Process: 289895 ExecStartPre=/nix/store/nr3x3p9a3m28f8yii4wfbckambjy6ba0-transmission-prestart (code=exited, status=226/NAMESPACE)
         IP: 0B in, 0B out
        CPU: 2ms

Aug 25 07:19:28 nixos-server systemd[1]: Starting Transmission BitTorrent Service...
Aug 25 07:19:28 nixos-server systemd[289895]: transmission.service: Failed to set up mount namespacing: /run/systemd/unit-root/mnt/storage-a/media/transmission/.config/transmission-daemon: No such file or directory
Aug 25 07:19:28 nixos-server systemd[289895]: transmission.service: Failed at step NAMESPACE spawning /nix/store/nr3x3p9a3m28f8yii4wfbckambjy6ba0-transmission-prestart: No such file or directory
Aug 25 07:19:28 nixos-server systemd[1]: transmission.service: Control process exited, code=exited, status=226/NAMESPACE
Aug 25 07:19:28 nixos-server systemd[1]: transmission.service: Failed with result 'exit-code'.
Aug 25 07:19:28 nixos-server systemd[1]: Failed to start Transmission BitTorrent Service.
warning: error(s) occurred while switching to the new configuration

```
