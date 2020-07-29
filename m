From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot: some documentation improvements
Date: Wed, 29 Jul 2020 21:25:39 +0000
Message-ID: <93942.rc462598770@nixpkgs.nixlore.dev>
In-Reply-To: <93942.patch.5e86bba0827a@nixpkgs.nixlore.dev>
References: <93942@nixpkgs.nixlore.dev> <93942.patch.5e86bba0827a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93942#discussion_r462598770
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/encrypted-devices.nix b/nixos/modules/tasks/encrypted-devices.nix
> @@ -65,12 +72,11 @@ in
>      boot.initrd = {
>        luks = {
>          devices =
> -          builtins.listToAttrs (map (dev: { name = dev.encrypted.label; value = { device = dev.encrypted.blkDev; }; }) keylessEncDevs);
> +          builtins.listToAttrs (map (dev: with dev.encrypted; { name = label; value = { device = blkDev; }; }) keylessEncDevs);

I actually prefer the longer variant because it makes clear where `label`, `blkDev` and `keylessEncDevs` are coming from.
