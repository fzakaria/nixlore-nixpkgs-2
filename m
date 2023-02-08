From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-cim: init at 5.1
Date: Wed, 08 Feb 2023 15:16:18 +0000
Message-ID: <211814.rc1100281013@nixpkgs.nixlore.dev>
In-Reply-To: <211814.rc1095389557@nixpkgs.nixlore.dev>
References: <211814@nixpkgs.nixlore.dev> <211814.rc1095389557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211814#discussion_r1100281013
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gnu-cim/default.nix b/pkgs/development/compilers/gnu-cim/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  postPatch = ''
> +    for fname in lib/{simulation,simset}.c; do
> +      substituteInPlace "$fname" \
> +        --replace \
> +          '#include "../../lib/cim.h"' \
> +          '#include "../lib/cim.h"'
> +    done

I believe this is simply because they build in `$(distdir)/_build` while `stdenv` does not. I don't really want to bend `stdenv` to accommodate their wonky build setup
