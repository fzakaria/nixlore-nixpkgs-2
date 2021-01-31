From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libschrift: 0.9.1 -> 0.10.0
Date: Sun, 31 Jan 2021 19:16:42 +0000
Message-ID: <111152.rc567470610@nixpkgs.nixlore.dev>
In-Reply-To: <111152.rc567470381@nixpkgs.nixlore.dev>
References: <111152@nixpkgs.nixlore.dev> <111152.rc567470381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111152#discussion_r567470610
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libschrift/default.nix b/pkgs/development/libraries/libschrift/default.nix
> @@ -2,18 +2,22 @@
> [...]
>    };
> 
>    postPatch = ''
>      substituteInPlace config.mk \
>        --replace "PREFIX = /usr/local" "PREFIX = $out"
> +  '' + lib.optionalString stdenv.isDarwin ''
> +    # on darwin unsigned long int != uint_fast32_t
> +    sed -i 's/typedef unsigned long\s\+SFT_Glyph;/#include <stdint.h>\

Now that the same change has been merged into upstream I could probably add the commit as a patch, but it's gonna have to be removed at the next release either way.
