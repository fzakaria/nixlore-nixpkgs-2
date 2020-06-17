From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hplip: Fix missing library
Date: Wed, 17 Jun 2020 13:25:05 +0000
Message-ID: <90609.rc441542071@nixpkgs.nixlore.dev>
In-Reply-To: <90609.rc441324567@nixpkgs.nixlore.dev>
References: <90609@nixpkgs.nixlore.dev> <90609.rc441324567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90609#discussion_r441542071
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/hplip/default.nix b/pkgs/misc/drivers/hplip/default.nix
> @@ -219,6 +222,10 @@ python3Packages.buildPythonApplication {
>        --replace {,${utillinux}/bin/}logger \
>        --replace {/usr,$out}/bin
>      remove-references-to -t ${stdenv.cc.cc} $(readlink -f $out/lib/*.so)
> +  '' + stdenv.lib.optionalString withQt5 ''
> +    for f in $out/bin/hp-*;do
> +      wrapQtApp $f

Yeah, if someone wants to clean this up, I'd happily review a PR, but don't feel it a pressing enough issue to do it myself :-)
