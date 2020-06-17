From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hplip: Fix missing library
Date: Wed, 17 Jun 2020 07:03:54 +0000
Message-ID: <90609.rc441324567@nixpkgs.nixlore.dev>
In-Reply-To: <90609.patch.907353b1e431@nixpkgs.nixlore.dev>
References: <90609@nixpkgs.nixlore.dev> <90609.patch.907353b1e431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90609#discussion_r441324567
X-GitHub-Login: doronbehar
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

FYI, I'm pretty sure the binaries are wrapped twice now. It should have been:

```
  preFixup = ''
    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
  ''
```

But it's not that bad...
