From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xp-pen-deco-01-v2-driver: init at 3.2.3.220323-1
Date: Thu, 04 Aug 2022 16:27:49 +0000
Message-ID: <182218.rc938007522@nixpkgs.nixlore.dev>
In-Reply-To: <182218.patch.7761d8aa5600@nixpkgs.nixlore.dev>
References: <182218@nixpkgs.nixlore.dev> <182218.patch.7761d8aa5600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182218#discussion_r938007522
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix b/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix
> @@ -0,0 +1,79 @@
> +{ lib
> +, stdenv
> +, fetchzip
> +, libusb

`libusb` is an alias (I think?), which we're not allowed to use in nixpkgs. This makes `nixpkgs-review` fail:
```
error: Function called without required argument "libusb" at /home/ivv/.cache/nixpkgs-review/pr-182218-1/nixpkgs/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix:4, did you mean "librsb", "libusb1" or "ibus"?
```
```suggestion
, libusb1
```
