From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell: pkgsStatic fixes
Date: Thu, 03 Mar 2022 01:21:18 +0000
Message-ID: <162374.rc818237113@nixpkgs.nixlore.dev>
In-Reply-To: <162374.patch.87e418c6b31f@nixpkgs.nixlore.dev>
References: <162374@nixpkgs.nixlore.dev> <162374.patch.87e418c6b31f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162374#discussion_r818237113
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.0.2.nix b/pkgs/development/compilers/ghc/9.0.2.nix
> @@ -106,8 +106,8 @@ let
>    '' + lib.optionalString (!enableProfiledLibs) ''
>      GhcLibWays = "v dyn"
>    '' + lib.optionalString enableRelocatedStaticLibs ''
> -    GhcLibHcOpts += -fPIC
> -    GhcRtsHcOpts += -fPIC
> +    GhcLibHcOpts += -fPIC -fexternal-dynamic-refs
> +    GhcRtsHcOpts += -fPIC -fexternal-dynamic-refs

Sorry, GitHub isn't letting me create an actual suggestion here, but how about writing this as:

```suggestion
  '' + 
  # These options are recommended by
  # https://www.tweag.io/blog/2020-09-30-bazel-static-haskell/
  # We're not sure why -fexternal-dynamic-refs is necessary.
  lib.optionalString enableRelocatedStaticLibs ''
    GhcLibHcOpts += -fPIC -fexternal-dynamic-refs
    GhcRtsHcOpts += -fPIC -fexternal-dynamic-refs
```

This same change should be made for `9.2.1.nix` as well.
