From: "cohomology" <cohomology@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to get Harfbuzz-0.0.gir into gobject-introspection?
Date: Sun, 20 Sep 2020 18:49:40 +0000
Message-ID: <98341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98341
X-GitHub-Login: cohomology
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I am beginner, but I try to use `NixOS` to compile a Haskell package which apparently needs gobject-introspection data for `harfbuzz`. Other distributions ship `HarfBuzz-0.0.gir` (see [Arch](https://www.archlinux.org/packages/extra/x86_64/harfbuzz/files/) here). I am no expert in NixOS, but there seems to be a Hen-Egg problem here, as all gobject-introspection data should reside inside `gobject-introspection`, but `Harfbuzz` needs `gobject-introspection`.

I looked how it's done for `cairo`, but the trick there doesn't seem to work, as the dependency there is reversed: `cairo` doesn't need `gobject-introspection`, but just the other way around.

@jtojnar : As you packaged `gobject-introspection`, you might have a clue.

See also [here](https://github.com/NixOS/nixpkgs/issues/34080), where the similar problem for `cairo` is addressed.

### Steps to reproduce

Not applicable

## Technical details

- system: `"x86_64-linux"`
 - host os: `Linux 5.4.66, NixOS, 20.03.3000.faf5bdea5d9 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(kilian): `"home-manager-20.03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98341
