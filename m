From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crystal_1_2: add support for aarch64-darwin
Date: Wed, 02 Feb 2022 00:17:27 +0000
Message-ID: <154194.rc797175847@nixpkgs.nixlore.dev>
In-Reply-To: <154194.patch.4343ce350dc7@nixpkgs.nixlore.dev>
References: <154194@nixpkgs.nixlore.dev> <154194.patch.4343ce350dc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154194#discussion_r797175847
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
> @@ -53,6 +55,8 @@ let
>          tar --strip-components=1 -C $out -xf ${src}
>          patchShebangs $out/bin/crystal
>        '';
> +
> +      broken = lib.versionOlder version "1.2.0" && isAarch64Darwin;

I don't think that's where `broken` goes -- 99% sure it only does things when inside the `meta` attribute, but I could be wrong.
