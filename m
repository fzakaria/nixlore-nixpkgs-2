From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] atop, netatop, nixos/atop: improve packaging and options
Date: Mon, 17 May 2021 13:21:15 +0000
Message-ID: <123053.rc633524010@nixpkgs.nixlore.dev>
In-Reply-To: <123053.rc633151485@nixpkgs.nixlore.dev>
References: <123053@nixpkgs.nixlore.dev> <123053.rc633151485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123053#discussion_r633524010
X-GitHub-Login: SuperSandro2000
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

nix does not care about 80 line length but whatever
