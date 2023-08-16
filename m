From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats: Add libconfig format generator
Date: Wed, 16 Aug 2023 13:05:20 +0000
Message-ID: <246115.rc1295868791@nixpkgs.nixlore.dev>
In-Reply-To: <246115.patch.3530342dccf3@nixpkgs.nixlore.dev>
References: <246115@nixpkgs.nixlore.dev> <246115.patch.3530342dccf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246115#discussion_r1295868791
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/libconfig/default.nix b/pkgs/pkgs-lib/formats/libconfig/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +
> +  libconfig-validator = runCommandCC "libconfig-validator"
> +    {
> +      buildInputs = [ libconfig ];
> +    }
> +    ''
> +      $CC -lconfig -x c - -o "$out" ${./validator.c}
> +    '';

These two derivations won't work with cross compilation.

I see two ways to fix it. Either
 - Turns these into proper packages, perhaps with `-nixos` suffix to indicate that they're unofficial but rather serve the (wider) NixOS project.
   - Also you could talk to upstream about making commands like these official. You'd help more people and consistency with the "outside world" is nice. Optional.
 - Or take everything from `buildPackages` (`buildPackages.rustPlatform`, `buildPackages.runCommandCC`, etc)
