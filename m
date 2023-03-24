From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: About the `networkmanager` group
Date: Fri, 24 Mar 2023 20:28:16 +0000
Message-ID: <222943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222943
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

So, I was cleaning up my NixOS config, when I noticed that my user was in the `networkmanager` group. Looking in manpages and on the Arch Wiki, I couldn't find any mention of such a group name for interacting with NetworkManager.
I then found out that this group is a "NixOS-exclusive". Specifically, it's a Polkit rule added by `networking.networkmanager.enable` ([here](https://github.com/NixOS/nixpkgs/blob/nixos-22.11/nixos/modules/services/networking/networkmanager.nix#L73-L82)).
[The manual](https://nixos.org/manual/nixos/unstable/index.html#sec-networkmanager), however, mentions it as if it was standard.
> All users that should have permission to change network settings must belong to the `networkmanager` group

The other thing that bugs me is that [according to the Arch Wiki](https://wiki.archlinux.org/title/NetworkManager#Set_up_PolicyKit_permissions):
> By default, all users in active local sessions are allowed to change most network settings without a password.

Which, as I'm writing this, it is not the case on NixOS: if you are not in the `networkmanager` group, changing network settings requires root permissions.
An exception to this is configuration through the graphical interfaces of DE's like KDE or Gnome, which use a keyring system that configures the password only for the specific user (but if you want to make the network available for everyone, then you need to go through Polkit).

(Note: I cannot test Arch right now, so the wiki may be wrong)

## Proposal

Is there any reason why NixOS is different in this regard?
If these differences are intended, I think that the manual should be more explicit on the fact that the Polkit rule about this group is added by `networking.networkmanager.enable`.
Or maybe it should be changed to be like Arch, where everyone can change NetworkManager's settings by default.
What do you think should be done? (I'm not the one to make the first choice, I just wanted to bring this to attention)

## Checklist

- [x] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [x] checked [open documentation issues] for possible duplicates
- [x] checked [open documentation pull requests] for possible solutions

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222943
