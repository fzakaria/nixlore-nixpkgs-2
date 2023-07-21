From: "vidbina" <vidbina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_doesn=E2=80=99t_boot:_symbol_grub=5Fis=5Fshim=5Flock?= =?utf-8?q?=5Fenabled_not_found?=
Date: Fri, 21 Jul 2023 05:57:13 +0000
Message-ID: <243026.c1645022231@nixpkgs.nixlore.dev>
In-Reply-To: <243026@nixpkgs.nixlore.dev>
References: <243026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243026#issuecomment-1645022231
X-GitHub-Login: vidbina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here. How do I downgrade GRUB?

# Update 2023-07-22

I tried to set

```nix
  boot.loader.grub = {
    extraGrubInstallArgs = [
      "--disable-shim-lock"
    ];
  };
```

but I still ended up with the symbol not found issue.

I then checked if I could set the version of `pkgs.grub2` but was too lazy to figure out how to override the grub2 correctly (especially when I noticed the `pkgs.grub2` and `pkgs.pkgsi686Linux.grub2` refs in [NixOS/nixpkgs modules/system/boot/loader/grub/grub.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/loader/grub/grub.nix#L11-L16) and wasn't sure what the idiomatic way is to ensure that my override would apply across all known spaces without having to override multiple times. Probably trivial to fix for some, but I'm tired considering the following:

🤦🏿‍♂️  Noticed that my nixpkgs was tracking `github:NixOS/nixpkgs/master` instead of a more stable `github:NixOS/nixpkgs/nixos-23.05` so I was asking for bleeding edge trouble. I downgraded to 23.05 which set GRUB2 back to 2.06. Problem solved for now!

:bulb: For the future it would be helpful to have an idiomatic and user-friendly (easy) way to set the version of grub2 more granularly. Like a `boot.loader.grub.pkg` option.
