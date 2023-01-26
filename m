From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashrom: enable meson build
Date: Thu, 26 Jan 2023 19:08:32 +0000
Message-ID: <212818.rc1088238531@nixpkgs.nixlore.dev>
In-Reply-To: <212818.patch.1a3cdea8cca7@nixpkgs.nixlore.dev>
References: <212818@nixpkgs.nixlore.dev> <212818.patch.1a3cdea8cca7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212818#discussion_r1088238531
X-GitHub-Login: jtojnar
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

I did not see `config_jlink_spi` in https://github.com/flashrom/flashrom/blob/v1.2.1/meson_options.txt
