From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix PR #193175
Date: Thu, 29 Sep 2022 10:55:33 +0000
Message-ID: <193495.c1262112352@nixpkgs.nixlore.dev>
In-Reply-To: <193495@nixpkgs.nixlore.dev>
References: <193495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193495#issuecomment-1262112352
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for introducing this bug! I actually tested that with `$ nix-shell -p nixos-generators --run "nixos-generate --format iso --configuration ./iso.nix -o result" -I nixpkgs=<patched nixpkgs>` where iso.nix is:
>
> ```
> { pkgs, modulesPath, lib, ... }: {
>   imports = [
>     "${modulesPath}/installer/cd-dvd/installation-cd-base.nix"
>   ];
>   boot.loader.grub.forcei686 = true;
>   # use the latest Linux kernel
>   boot.kernelPackages = pkgs.linuxPackages_latest;
>   boot.supportedFilesystems = lib.mkForce ["ext4fs"];
> }
> ```
I'm surprised that that worked. Maybe something else was also going on.
At least this was caught early. Very early in fact, because the error was discovered by Nix's _static_ scope checking. :nerd_face:
