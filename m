From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gdal: 3.4.2 -> 3.5.2
Date: Wed, 02 Nov 2022 03:26:10 +0000
Message-ID: <179406.c1299514154@nixpkgs.nixlore.dev>
In-Reply-To: <179406@nixpkgs.nixlore.dev>
References: <179406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179406#issuecomment-1299514154
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> /nix/store/calymr21x6vm8lxg7nx6bc37bl82rcbb-mapnik-unstable-2022-10-18/include/mapnik/color.hpp:33:10: fatal error: boost/operators.hpp: No such file or directory
>    33 | #include <boost/operators.hpp>
>       |          ^~~~~~~~~~~~~~~~~~~~~
> 
> /nix/store/calymr21x6vm8lxg7nx6bc37bl82rcbb-mapnik-unstable-2022-10-18/include/mapnik/value/types.hpp:34:10: fatal error: unicode/uversion.h: No such file or directory
>    34 | #include <unicode/uversion.h> // for U_NAMESPACE_QUALIFIER
>       |          ^~~~~~~~~~~~~~~~~~~~
> 
> /nix/store/calymr21x6vm8lxg7nx6bc37bl82rcbb-mapnik-unstable-2022-10-18/include/mapnik/text/font_feature_settings.hpp:38:10: fatal error: harfbuzz/hb.h: No such file or directory
>    38 | #include <harfbuzz/hb.h>
>       |          ^~~~~~~~~~~~~~~
> ```
Should we add `boost`, `icu`, and `harfbuzz` to mapnik's `propagatedBuildInputs`?

Though even with these inputs, `perlPackages.Tirex` fails with
```
metatilehandler.cc:28:10: fatal error: mapnik/box2d.hpp: No such file or directory
   28 | #include <mapnik/box2d.hpp>
      |          ^~~~~~~~~~~~~~~~~~
```
