From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] flake.nix: NixOS `nixpkgs` registry pin as `nixos`
Date: Sun, 23 Oct 2022 19:52:50 +0000
Message-ID: <197424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197424
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

On a given NixOS system, if a user discovers the `nix.registry` option, they may wish to set the nixpkgs of their system as a pin for convenience, and rightfully so.

However, pinning the global nixpkgs to a `/nix/store` path can wreak havoc with the lockfile of any other flake with an indirect reference to nixpkgs, borking it for anyone who tries to call it remotely.

This is simply bad UX. It should be hard to do the wrong thing, but this is nearly inevitable.

Instead of expecting the user to discover this on their own, we should offer them the convenience of a pinning of their system's nixpkgs as `nixos` and encourage them to use it as their "goto" nixpkgs, analogous to `<nixpkgs>` in "pre-flake" material, but more precise.

Since we can expect this reference to exist we can always point to it in documentation and reference material.

Anecdotally, I don't think we want a users first impression of a flakes based NixOS system to be that `nix shell nixpkgs#*` always seems to redownload the world, and if they are keen enough to quickly discover the root cause and attempt to address it with `nix.registry.nixpkgs.flake` they will run into an even trickier, opaque breakage.

This is also consistent with the previous channels semantic, where on nixos the system channel was labeled `nixos`, and on other systems it was `nixpkgs`.

###### Things done

- [x] Always pin a `nixos` flake reference in the NixOS system registry, pointing to the nixpkgs used to evaluate the system.
- [ ] Documentation

---
GitHub: https://github.com/NixOS/nixpkgs/pull/197424
base-commit: 2bf9d4fbe9f7c87ce70770a6c6fde40766055a12
