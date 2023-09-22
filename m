From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/make-squashfs.nix: allow disabling compression
Date: Fri, 22 Sep 2023 18:15:46 +0000
Message-ID: <256709.rc1334693558@nixpkgs.nixlore.dev>
In-Reply-To: <256709.patch.5a718794d0f5@nixpkgs.nixlore.dev>
References: <256709@nixpkgs.nixlore.dev> <256709.patch.5a718794d0f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256709#discussion_r1334693558
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-squashfs.nix b/nixos/lib/make-squashfs.nix
> @@ -8,6 +8,9 @@
>    comp ? "xz -Xdict-size 100%"
>  }:
>  
> +let
> +  compFlag = if comp == "none" then "-no-compression" else "-comp ${comp}";

I think changing the type of `isoImage.squashfsCompression` to `nullOr str` as you described would be better since the string `none` isn't a valid `-comp` value.

Note that currently, the defaults and example for `isoImage.squashfsCompression` include _other parameters_ than `-comp`. For that reason, it might be even better to switch to a `listOf str` that are added as params, and rework the existing defaults to use that option, and make `squashfsCompression` a simple enum. In other words, you could use `squashfsCompression` to generate values for a new option like `squashfsExtraArgs`.
