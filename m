From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chickenPackages_5.chickenEggs.scheme2c-compatibility: fix build on x86_64-darwin
Date: Wed, 14 Jun 2023 20:20:00 +0000
Message-ID: <237766.rc1230121870@nixpkgs.nixlore.dev>
In-Reply-To: <237766.rc1229754542@nixpkgs.nixlore.dev>
References: <237766@nixpkgs.nixlore.dev> <237766.rc1229754542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237766#discussion_r1230121870
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
> @@ -59,7 +62,9 @@ in
>    plot = addToBuildInputs pkgs.plotutils;
>    postgresql = addToBuildInputsWithPkgConfig pkgs.postgresql;
>    rocksdb = addToBuildInputs pkgs.rocksdb;
> -  scheme2c-compatibility = addPkgConfig;
> +  scheme2c-compatibility = old:
> +    addToNativeBuildInputs (lib.optionals (stdenv.isDarwin && stdenv.isx86_64) [ pkgs.memorymappingHook ])

Done.
