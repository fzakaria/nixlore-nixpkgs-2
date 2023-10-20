From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ubootOdroidN2: init
Date: Fri, 20 Oct 2023 09:42:46 +0000
Message-ID: <245100.rc1366737808@nixpkgs.nixlore.dev>
In-Reply-To: <245100.patch.75fa46719eb0@nixpkgs.nixlore.dev>
References: <245100@nixpkgs.nixlore.dev> <245100.patch.75fa46719eb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245100#discussion_r1366737808
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -126,6 +127,48 @@ let
> [...]
> +    rev = "4369a138ca24c5ab932b8cbd1af4504570b709df";
> +    sha256 = "sha256-mGRUwdh3nW4gBwWIYHJGjzkezHxABwcwk/1gVRis7Tc=";
> +    meta.license = lib.licenses.unfreeRedistributableFirmware;
> +  };
> +
> +  # Flashing instructions:
> +  # dd if=${drv}/u-boot.bin.sd.bin of=$DEV conv=fsync,notrunc bs=512 skip=1 seek=1
> +  # dd if=${drv}/u-boot.bin.sd.bin of=$DEV conv=fsync,notrunc bs=1 count=440

If you have an expression for building SD image which uses this, you can put these into `sdImage.postBuildCommands`, check out https://github.com/novena-next/nixos-novena/blob/master/configuration.nix#L62-L64

The comment is fine of course, it's just something you might find interesting. :smile:
