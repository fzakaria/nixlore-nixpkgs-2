From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Font joypixels emoji
Date: Fri, 07 Aug 2020 22:46:01 +0000
Message-ID: <94892.rc467316860@nixpkgs.nixlore.dev>
In-Reply-To: <94892.rc467301930@nixpkgs.nixlore.dev>
References: <94892@nixpkgs.nixlore.dev> <94892.rc467301930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94892#discussion_r467316860
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/joypixels/default.nix b/pkgs/data/fonts/joypixels/default.nix
> @@ -1,24 +1,95 @@
> -{ stdenv, fetchurl }:
> +{ stdenv, fetchurl, acceptLicense ? false }:

`config` values are used very freely in nixpkgs, since they don't cost anything. And setting a `config` value is pretty easy on both NixOS and with `nix-env`, much easier than an overlay. An overlay for `nix-env` to do such an override would be such a file in ~/.config/nixpkgs/overlays/joypixel-accept
```nix
self: super: {
  joypixels = super.joypixels.override { acceptLicense = true; };
}
```

In comparison, with `config`, it's just this in ~/.config/nixpkgs/config.nix:
```nix
{
  joypixels.acceptLicense = true;
}
```

And it's similarly easy on NixOS
