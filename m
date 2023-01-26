From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashrom: enable meson build
Date: Thu, 26 Jan 2023 19:37:34 +0000
Message-ID: <212818.rc1088264859@nixpkgs.nixlore.dev>
In-Reply-To: <212818.rc1088238531@nixpkgs.nixlore.dev>
References: <212818@nixpkgs.nixlore.dev> <212818.rc1088238531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212818#discussion_r1088264859
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/flashrom/default.nix b/pkgs/tools/misc/flashrom/default.nix
> @@ -20,20 +23,36 @@ stdenv.mkDerivation rec {
> [...]
> -  makeFlags = [ "PREFIX=$(out)" "libinstall" ]
> -    ++ lib.optional jlinkSupport "CONFIG_JLINK_SPI=yes";
> +  # These options were reworked in the 1.3.0 release,
> +  # we'd instead say something like:
> +  #   let programmers = lib.concatStringsSep "," ([ "auto" ] ++ optional jlinkSupport [ "_jlink_" ];
> +  #   in "-Dprogrammer=${programmers};"
> +  mesonFlags = [
> +    (lib.strings.mesonBool "-Dconfig_jlink_spi" jlinkSupport)

Ah damn, it only got introduced in 1.3.0, not sure how I missed this.

Right, so we'll have to wait for a new release I guess, I'll close this PR, sorry for the noise.
