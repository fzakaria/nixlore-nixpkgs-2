From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chickenPackages: various fixes
Date: Wed, 12 Apr 2023 21:06:17 +0000
Message-ID: <225860.rc1164654211@nixpkgs.nixlore.dev>
In-Reply-To: <225860.patch.2120f22bafa0@nixpkgs.nixlore.dev>
References: <225860@nixpkgs.nixlore.dev> <225860.patch.2120f22bafa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225860#discussion_r1164654211
X-GitHub-Login: Et7f3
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

Why `-L`

```
    {
       # TODO: Weird the ld wrapper didn't find the libs
       postPatch = old.postPatch or "" + "substituteInPlace build-stfl.scm --replace 'pkg-config --libs stfl' 'pkg-config --libs stfl ncurses'";
     }
     // (addToBuildInputsWithPkgConfig [ pkgs.ncurses pkgs.stfl ] old);
```

https://github.com/Et7f3/nixpkgs/commit/3564e9f77485a60a69a5b71d2bc1dac0314fbcba
