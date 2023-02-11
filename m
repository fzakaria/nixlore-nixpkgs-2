From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [Backport release-22.11] GNOME updates
Date: Sat, 11 Feb 2023 09:34:45 +0000
Message-ID: <215722.c1426675605@nixpkgs.nixlore.dev>
In-Reply-To: <215722@nixpkgs.nixlore.dev>
References: <215722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215722#issuecomment-1426675605
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ofborg test gnome

Looks like 22.11 is missing #206291. You can use `glib.mkHardcodeGsettingsPatch` (and `glib-schema-to-var`, see [example](https://github.com/nixos/nixpkgs/blob/release-22.11/pkgs/desktops/gnome/core/evolution-data-server/default.nix#L153)), or drop the libnma update script change, or just drop the entire libnma bump (we don't use update scripts on stable channels anyway :man_shrugging:)

```
Cannot nix-instantiate `nixosTests.gnome' because:
error: Function called without required argument "makeHardcodeGsettingsPatch" at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/ofborg-evaluator-3/pkgs/tools/networking/networkmanager/libnma/default.nix:27
```
