From: "icyrockcom" <icyrockcom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: spago
Date: Sat, 26 Aug 2023 01:40:13 +0000
Message-ID: <251496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251496
X-GitHub-Login: icyrockcom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

It's not building in hydra, e.g.:

https://hydra.nixos.org/job/nixpkgs/staging-next/spago.x86_64-linux

Last successful build on 2023-08-14, first failed build 2023-08-19.

Same thing on my system as well.

### Build log

https://hydra.nixos.org/build/232499930/nixlog/256

### Additional context

I looked at the definition:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/configuration-nix.nix#L807

and it looks like it's specifically hardcoded to use GHC 9.0. I'm not sure if the rest of overrides are needed.

It seems a 0.21.0 has been released a few months back:

https://github.com/purescript/spago/releases/tag/0.21.0

which among other things fixes aeson 2 compatibility:

https://github.com/purescript/spago/issues/887

for which there's a tracking issue in nixpkgs:

https://github.com/NixOS/nixpkgs/issues/167859

### Notify maintainers

@cdepillabout

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.46, NixOS, 23.11 (Tapir), 23.11.20230824.1832497`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos, nixpkgs"`
 - channels(izi): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/251496
