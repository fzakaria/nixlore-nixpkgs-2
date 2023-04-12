From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chickenPackages: reduce brokenOnDarwin
Date: Wed, 12 Apr 2023 12:56:52 +0000
Message-ID: <225889.rc1164098046@nixpkgs.nixlore.dev>
In-Reply-To: <225889.rc1164091528@nixpkgs.nixlore.dev>
References: <225889@nixpkgs.nixlore.dev> <225889.rc1164091528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225889#discussion_r1164098046
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
> @@ -35,33 +35,46 @@ in {
> [...]
>    glfw3 = addToBuildInputsWithPkgConfig pkgs.glfw3;
> +  glls = addPkgConfig;
> +  iconv = addToBuildInputs (lib.optional stdenv.isDarwin pkgs.libiconv);
>    icu = addToBuildInputsWithPkgConfig pkgs.icu;
>    imlib2 = addToBuildInputsWithPkgConfig pkgs.imlib2;
> -  lazy-ffi = old: (brokenOnDarwin old) // (addToBuildInputs pkgs.libffi old);
> +  lazy-ffi = old:
> +    # fatal error: 'ffi/ffi.h' file not found

Yeah, it should work with

```nix
  lazy-ffi = old:
    (addToBuildInputs pkgs.libffi old) // {
      postPatch = lib.optionalString stdenv.isDarwin ''
        substituteInPlace lazy-ffi.scm \
          --replace "ffi/ffi.h" "ffi.h"
      '';
    };
```

Added in #225860.
