From: "graysonhead" <graysonhead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: avahi / nssmdns working inconsistently
Date: Sat, 09 Jul 2022 18:28:45 +0000
Message-ID: <180883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180883
X-GitHub-Login: graysonhead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Recently I've started converting a lot of my desktops to NixOS. Things have been going swimmingly, but one persistent issue I've had is inconsistent printer support via mdns. Adding the printer works fine, but print jobs often fail with an error message of `Unable to locate printer "<hostname>.local`. Restarting the print job will result in it completing sucesfully.

Digging down a bit further, I see an explanation for this behavior when I ping or resolve the host:
```console
[grayson@green:~]$ ping brn30055c705e6e.local
ping: brn30055c705e6e.local: System error

[grayson@green:~]$ ping brn30055c705e6e.local
PING brn30055c705e6e.local (10.5.5.159) 56(84) bytes of data.
64 bytes from 10.5.5.159 (10.5.5.159): icmp_seq=1 ttl=255 time=4.41 ms
```
```console
[grayson@green:~]$ getent hosts brn30055c705e6e.local

[grayson@green:~]$ getent hosts brn30055c705e6e.local
10.5.5.159      brn30055c705e6e.local
```
At first I thought it was just the first query that would fail, and subsequent ones would hit a cache of some kind, but it turns out the behavior is much more random than that:
```console
[grayson@green:~]$ getent hosts brn30055c705e6e.local
10.5.5.159      brn30055c705e6e.local

[grayson@green:~]$ getent hosts brn30055c705e6e.local
10.5.5.159      brn30055c705e6e.local

[grayson@green:~]$ getent hosts brn30055c705e6e.local

[grayson@green:~]$ getent hosts brn30055c705e6e.local
10.5.5.159      brn30055c705e6e.local

[grayson@green:~]$ getent hosts brn30055c705e6e.local
10.5.5.159      brn30055c705e6e.local

[grayson@green:~]$ getent hosts brn30055c705e6e.local

[grayson@green:~]$ getent hosts brn30055c705e6e.local

```
But `avahi-resolve` consistently works, I've yet to see it fail:
```console
[grayson@green:~]$ avahi-resolve -n brn30055c705e6e.local
BRN30055C705E6E.local   10.5.5.159
```
This leads me to believe that the issue is somewhere in the nss-mdns integration.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Check avahi-resolve to ensure device is functioning properly
2. Repeatedly ping/resolve the .local address
3. Sadness :(

### Expected behavior
An address which can be resolved by avahi-resolve consistently should be consistently resolved by the system/nss.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[grayson@green:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.52, NixOS, 22.05 (Quokka), 22.05.20220708.71d7a4c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Most of the relevant configuration is here: https://github.com/graysonhead/nixos-configs/blob/main/roles/plasma-desktop.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/180883
