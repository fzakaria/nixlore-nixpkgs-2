From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chickenPackages: various fixes
Date: Wed, 12 Apr 2023 21:20:13 +0000
Message-ID: <225860.rc1164665122@nixpkgs.nixlore.dev>
In-Reply-To: <225860.rc1164654211@nixpkgs.nixlore.dev>
References: <225860@nixpkgs.nixlore.dev> <225860.rc1164654211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225860#discussion_r1164665122
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
> @@ -68,13 +66,11 @@ in {
> [...]
> +    (addToBuildInputs pkgs.libstemmer old)
> +    // (addToCscOptions "-L -lstemmer" old);
>    stfl = old:
> -    # Undefined symbols for architecture arm64: "_clearok"
> -    (brokenOnDarwin old)
> -    // (addToBuildInputs [ pkgs.ncurses pkgs.stfl ] old);
> +    (addToBuildInputs [ pkgs.ncurses pkgs.stfl ] old)
> +    // (addToCscOptions "-L -lncurses" old);

`-L OPTION` is the way to pass options to linkers from `csc`. But yes, your solution is the best.
