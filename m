From: "rien" <rien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support pluggable ethernet devices (avoid "Timed out while waiting for device")
Date: Wed, 12 Jan 2022 14:32:19 +0000
Message-ID: <154737.c1011105151@nixpkgs.nixlore.dev>
In-Reply-To: <154737@nixpkgs.nixlore.dev>
References: <154737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154737#issuecomment-1011105151
X-GitHub-Login: rien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[rien@chaos]$ systemctl list-dependencies --reverse sys-subsystem-net-devices-enp0s13f0u1u4.device
sys-subsystem-net-devices-enp0s13f0u1u4.device
○ └─network-addresses-enp0s13f0u1u4.service
```
Which in turn is a dependency of `network-setup.service` and part of the `network.target`:
```
[rien@chaos]$ systemctl list-dependencies --reverse network-addresses-enp0s13f0u1u4.service
network-addresses-enp0s13f0u1u4.service
● ├─network-setup.service
● └─network.target
○   ├─cups.service
●   ├─dhcpcd.service
●   ├─network-setup.service
●   └─wpa_supplicant-wlp114s0.service
```
Which seems to be defined at https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/tasks/network-interfaces-scripted.nix#L170

You should be able to reproduce this locally by adding `networking.interfaces.idontexist.useDHCP = true;` to your NixOS config.
