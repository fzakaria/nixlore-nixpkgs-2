From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dmd D compiler update
Date: Wed, 18 Aug 2021 18:15:57 +0000
Message-ID: <127932.rc691496147@nixpkgs.nixlore.dev>
In-Reply-To: <127932.rc681925798@nixpkgs.nixlore.dev>
References: <127932@nixpkgs.nixlore.dev> <127932.rc681925798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127932#discussion_r691496147
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4066,7 +4066,19 @@ in
> [...]
> +  dmd_2_95 = callPackage ../development/compilers/dmd
> +  { version = "2.095.1";
> +    inherit (darwin.apple_sdk.frameworks) Foundation;
> +  };
> +  dmd_2_96 = callPackage ../development/compilers/dmd
> +  { version = "2.096.1";
> +    inherit (darwin.apple_sdk.frameworks) Foundation;
> +  };

Sorry but I also think that maintaining multiple versions is not a good idea.
Sometimes it really is the case that some project doesn't compile anymore with the newest compiler but that happens decreasingly often and it often is just a matter of pinging the project maintainers to update the code.
It's also possible to incorporate those changes into the nixpkgs until a real release is ready and if a project is so unmaintained that it's not getting fixed it can either be disabled, completely removed or fixed by an interested nixpkgs maintainer.
If somebody needs another version of the compiler for development it's very easy to build one itself via the already provided compiler from nixpkgs.
But for this scenario it would probably also make sense to just use something like DVM (https://code.dlang.org/packages/dvm) but I never tried if that works in Nix.

Regarding the maintenance burden. Out of experience I can tell that it was much less of a hassle to update all the depending packages than updating the dlang compilers. That has a lot to do with the fact that most of the tests are run for the compilers and that there are not that many packages in nixpkgs but I think that will not change so fast if ever.

I always tried to choose the latest stable version for dmd and LDC with the same frontend version when I updated the packages. Apart from this I would not care that much about the compiler version.
