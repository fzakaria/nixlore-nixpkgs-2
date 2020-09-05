From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontconfig: Stop using versioned config dirs
Date: Sat, 05 Sep 2020 21:05:09 +0000
Message-ID: <95358.rc483989860@nixpkgs.nixlore.dev>
In-Reply-To: <95358.rc483989812@nixpkgs.nixlore.dev>
References: <95358@nixpkgs.nixlore.dev> <95358.rc483989812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95358#discussion_r483989860
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
> @@ -106,32 +94,22 @@ stdenv.mkDerivation rec {
> [...]
> -      --stringparam fontconfig "$out" \
> -      --stringparam fontconfigConfigVersion "${configVersion}" \
>        --path $out/share/xml/fontconfig \
>        ${./make-fonts-conf.xsl} $out/etc/fonts/fonts.conf \
>        > fonts.conf.tmp
>      mv fonts.conf.tmp $out/etc/fonts/fonts.conf
> -
> -    # Make it easier to remove user config in NixOS module.

(or https://github.com/NixOS/nixpkgs/pull/95358/files#diff-376672cba12c87d4103e6134632e306fR203 remove the symlink in case `cfg.includeUserConf` is false?
