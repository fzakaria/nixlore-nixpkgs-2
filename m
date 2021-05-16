From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] atop, netatop, nixos/atop: improve packaging and options
Date: Sun, 16 May 2021 23:23:29 +0000
Message-ID: <123053.rc633153629@nixpkgs.nixlore.dev>
In-Reply-To: <123053.rc633151485@nixpkgs.nixlore.dev>
References: <123053@nixpkgs.nixlore.dev> <123053.rc633151485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123053#discussion_r633153629
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/atop/default.nix b/pkgs/os-specific/linux/atop/default.nix
> @@ -9,31 +19,55 @@ stdenv.mkDerivation rec {
> [...]
> +    rm -rf $out/{var,etc}
> +    rm -rf $out/bin/atop{sar,}-${version}
> +  '' + (if withAtopgpu then ''
> +    wrapPythonPrograms
> +  '' else ''
> +    rm $out/lib/systemd/system/atopgpu.service
> +    rm $out/bin/atopgpud
> +    rm $out/share/man/man8/atopgpud.8

Not sure why introduce a line longer than 80 characters here.
