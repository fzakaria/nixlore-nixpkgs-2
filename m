From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.interfaces.<name>.ipv4.routes makes network-addresses-<name>.service fail on boot
Date: Sun, 06 Dec 2026 00:08:11 +0000
Message-ID: <162260.c7448114880@nixpkgs.nixlore.dev>
In-Reply-To: <162260@nixpkgs.nixlore.dev>
References: <162260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162260#issuecomment-7448114880
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is now obsolete, as `network-setup` no longer exists:

> I'm wondering if NixOS would need this to declare the correct order:
>
>   systemd.services."network-setup".after = [
>     "network-addresses-${ethernetInterfaceName}.service"
>   ];

What I was fixing with that should be fixed since NixOS 26.05 for the scripted networking backend:

* `network-setup.service` no longer exists
* the default gateway is now configured at the end of the respective `network-addresses-<iface>.service`, after that interface's addresses have been assigned:
  * Address assignment:
    * https://github.com/NixOS/nixpkgs/blob/2a66e9f9e6e8b3c49478367a8cfdee2705d595af/nixos/modules/tasks/network-interfaces-scripted.nix#L271
  * Default gateway assignment:
    * https://github.com/NixOS/nixpkgs/blob/2a66e9f9e6e8b3c49478367a8cfdee2705d595af/nixos/modules/tasks/network-interfaces-scripted.nix#L303-L305
* So the race between setting the default route and assigning the address can no longer happen.
and then, in the same script, the default gateway:

Relevant changes:

* #481473
  * Commit "nixos/network-interfaces: remove network-setup" (355908755a54d1f0c7311284185fcc5b60fb5f68).
    * Commit message says it moves "the default gateway setup into the relative network-addresses-\*.service unit".
* It was reverted in 85a509502df8222c6116a333a68f6748d80bb9ea because it broke systemd stage 1 (#509254).
* #515773 "nixos/network-interfaces: remove network-setup [v2]" re-applied it (13f0bd5f924c4498e734aa501fac5baefccd1ffd) together with the systemd-initrd fix ff3a0a4565cf.
* The [26.05 release notes](https://github.com/NixOS/nixpkgs/blob/2a66e9f9e6e8b3c49478367a8cfdee2705d595af/nixos/doc/manual/release-notes/rl-2605.section.md?plain=1#L318) say:

  > In the "scripted" backend, `network-setup.service` has been removed and the network configuration services are now part of `network.target`, which is now directly pulled into `multi-user.target`.

---

So does anybody still have this problem with >= 26.05?
