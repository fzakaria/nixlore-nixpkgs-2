From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules: Add declarationPositions
Date: Sun, 20 Aug 2023 11:49:47 +0000
Message-ID: <249243.rc1299363504@nixpkgs.nixlore.dev>
In-Reply-To: <249243.r1585879811@nixpkgs.nixlore.dev>
References: <249243@nixpkgs.nixlore.dev> <249243.r1585879811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249243#discussion_r1299363504
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules/freeform-submodules.nix b/lib/tests/modules/freeform-submodules.nix
> @@ -3,6 +3,9 @@
>    options.fooDeclarations = lib.mkOption {
>      default = (options.free.type.getSubOptions [])._freeformOptions.foo.declarations;
>    };
> +  options.fooDeclarationsLoc = lib.mkOption {
> +    default = (options.free.type.getSubOptions [])._freeformOptions.foo.declarationsWithLocations;
> +  };

This doesn't seem like the right place to test this since it's not really related to freeform modules. Instead you can add more modules in the `lib/tests/modules` directory and call those from the test script.
