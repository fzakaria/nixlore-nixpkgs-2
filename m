From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.ModuleBuild and .FileBaseDir: fix cross-compilation WIP
Date: Thu, 30 Mar 2023 01:52:12 +0000
Message-ID: <222427.rc1152650584@nixpkgs.nixlore.dev>
In-Reply-To: <222427.patch.8795962f6d8b@nixpkgs.nixlore.dev>
References: <222427@nixpkgs.nixlore.dev> <222427.patch.8795962f6d8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222427#discussion_r1152650584
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -15233,6 +15233,10 @@ let
>        url = "mirror://cpan/authors/id/L/LE/LEONT/Module-Build-0.4231.tar.gz";
>        hash = "sha256-fg9MaSwXQMGshOoU1+o9i8eYsvsmwJh3Ip4E9DCytxc=";
>      };
> +    postPatch = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
> +      # use fullperl since default perl do not support dynamic linking
> +      export PATH="$fullperl/bin:$PATH"

use `addToSearchPath PATH "$fullperl/bin"`
