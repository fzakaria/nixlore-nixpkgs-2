From: "alex-giusi-tiri" <alex-giusi-tiri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LightDM Background Cannot Be Set to a Colour
Date: Sun, 06 Dec 2020 22:31:55 +0000
Message-ID: <106109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106109
X-GitHub-Login: alex-giusi-tiri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello!

I was trying to set the lightdm background to a colour, for example:
`services.xserver.displayManager.lightdm.background = "#7F7F7F";`
But, because its type is a path, it would not work.
It works with a local nixpkgs(-20.03) repository, having the type set to string.

I found the issue https://github.com/NixOS/nixpkgs/issues/12684 to be relevant;
it was fixed in commitment https://github.com/NixOS/nixpkgs/commit/ab2db6239d47a174fb3e84065c30bcb6a19cc4fc, but at some point, in one of the commitments https://github.com/NixOS/nixpkgs/commit/20bfce5060361d86fffe8b2f4d09564c5b5aa6e5 or https://github.com/NixOS/nixpkgs/commit/3d1706c28df08ca09e9502ef9e17322ea71a70a4, it was changed back to path.
Why? Could we have the type to be a string?

Thank you!
Best regards!

**Metadata**
`nix-shell -p nix-info --run "nix-info -m"`:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.81, NixOS, 20.09.2152.e34208e1003 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"nixos-20.09.2152.e34208e1003"`
 - channels(alex): `"nixos-20.03.2349.6460602eec5ced5b9720f4d9fdb0dd717b89b4fd-cust.tar.xz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106109
