From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Font joypixels emoji
Date: Fri, 07 Aug 2020 21:58:26 +0000
Message-ID: <94892.rc467301930@nixpkgs.nixlore.dev>
In-Reply-To: <94892.patch.5902a08028d4@nixpkgs.nixlore.dev>
References: <94892@nixpkgs.nixlore.dev> <94892.patch.5902a08028d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94892#discussion_r467301930
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/joypixels/default.nix b/pkgs/data/fonts/joypixels/default.nix
> @@ -1,24 +1,95 @@
> -{ stdenv, fetchurl }:
> +{ stdenv, fetchurl, acceptLicense ? false }:

On IRC jlv suggested using `config` for this, which I think is a great idea because there's already `config.allowUnfree` and others. I'd use `config.joypixels.acceptLicense` specifically. This then also allows easy persistent installations with `nix-env`, because people will be able to use `~/.config/nixpkgs/config.nix` to change the `config` (whereas overriding with `nix-env` is pretty hard).
