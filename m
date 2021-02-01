From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel: 3.3.1 -> 3.7.2
Date: Mon, 01 Feb 2021 21:17:20 +0000
Message-ID: <105439.rc568145298@nixpkgs.nixlore.dev>
In-Reply-To: <105439.patch.a6e18b475807@nixpkgs.nixlore.dev>
References: <105439@nixpkgs.nixlore.dev> <105439.patch.a6e18b475807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105439#discussion_r568145298
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_3/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_3/default.nix
> @@ -169,13 +171,19 @@ stdenv.mkDerivation rec {
> [...]
>      ../trim-last-argument-to-gcc-if-empty.patch
>  
> +    # On Darwin, using clang 6 to build fails because of a linker error (see #105573),
> +    # but using clang 7 fails because libarclite_macosx.a cannot be found when linking
> +    # the xcode_locator tool.
> +    # This patch removes using the -fobjc-arc compiler option and makes the code
> +    # compile without automatic reference counting. Caveat: this leaks memory, but
> +    # we neglect this fact.

```suggestion
    # we accept this fact because xcode_locator is only a short-lived process used during the build.
```
