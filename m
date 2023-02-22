From: "matleborgne" <matleborgne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Intel wifi card and ethernet conflicting with hardware.enableRedistributableFirmware option
Date: Wed, 22 Feb 2023 22:28:32 +0000
Message-ID: <217759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217759
X-GitHub-Login: matleborgne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Wifi and ethernet are conflicting on my machine, with NixOS only (not Arch, Ubuntu, Fedora, etc.).
It seems to be linked with the use of `hardware.enableRedistributableFirmware` option.

To be more precise, I use GNOME with NetworkManager, and here is my "network configuration"
```nix
{
  networking.hostName = "${hostname}";
  networking.useDHCP = false;
  networking.networkmanager.enable = true;  
}

```
I already tried to add some `networking.interfaces.eno1.useDHCP = true;` option, but it does not change anything.

Here are the references of my hardware
```console
[user@system:~]$ lspci | egrep -i 'ethernet|wi-fi'
00:1f.6 Ethernet controller: Intel Corporation Ethernet Connection (12) I219-V
04:00.0 Network controller: Intel Corporation Wi-Fi 6 AX200 (rev 1a)
```
### Advanced description

With `hardware.enableRedistributableFirmware = true;` => Wifi works but ethernet drops and then is totally down.
Without it, ethernet works as expected, but the wifi does not work. The wifi card does not appear at all as an interface and I have...
```console
[user@system:~]$ dmesg | grep iwlwifi
...
[   36.162920] iwlwifi 0000:04:00.0: Direct firmware load for iwlwifi-cc-a0-40.ucode failed with error -2
[   36.162928] iwlwifi 0000:04:00.0: Direct firmware load for iwlwifi-cc-a0-39.ucode failed with error -2
[   36.162929] iwlwifi 0000:04:00.0: no suitable firmware found!
[   36.162946] iwlwifi 0000:04:00.0: minimum version required: iwlwifi-cc-a0-39
[   36.162962] iwlwifi 0000:04:00.0: maximum version supported: iwlwifi-cc-a0-72
[   36.162978] iwlwifi 0000:04:00.0: check git://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git
```
and
```console
[user@system:~]$ ip link
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN mode DEFAULT group default qlen 1000
...
2: eno1: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc fq_codel state UP mode DEFAULT group default qlen 1000
...
```
So it seems that the firmware is necessary for my wifi card to be detected, but inteferes with my ethernet.

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.10, NixOS, 22.11 (Raccoon), 22.11.2345.af96094e9b8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217759
