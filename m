From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2: 2.06 -> unstable-2023-07-03
Date: Sat, 01 Jul 2023 13:19:24 +0000
Message-ID: <240887.rc1248835299@nixpkgs.nixlore.dev>
In-Reply-To: <240887.rc1248832129@nixpkgs.nixlore.dev>
References: <240887@nixpkgs.nixlore.dev> <240887.rc1248832129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240887#discussion_r1248835299
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grub/default.nix b/pkgs/tools/misc/grub/default.nix
> @@ -52,301 +54,17 @@ assert !(efiSupport && xenSupport);
> [...]
> -    })
> -
> -    # fix incompatibility with e2fsprogs 1.47+
> -    (fetchpatch {
> -      url = "https://git.savannah.gnu.org/cgit/grub.git/patch/?id=7fd5feff97c4b1f446f8fcf6d37aca0c64e7c763";
> -      sha256 = "sha256-pejn1bJkC7XnT2ODaxeERHUrMOONoBV6w0wF2Z2ZKWI=";
> -    })
> +    ./add-hidden-menu-entries.patch

It's used by the live ISO to hotkey switching between text and graphical modes.
