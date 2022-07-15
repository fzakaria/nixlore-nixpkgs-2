From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnumake: unconditionally disable guileSupport on bootstrap
Date: Fri, 15 Jul 2022 08:04:42 +0000
Message-ID: <181536.c1185287819@nixpkgs.nixlore.dev>
In-Reply-To: <181536@nixpkgs.nixlore.dev>
References: <181536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181536#issuecomment-1185287819
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like a good idea to add to make:
> 
> ```nix
> passthru.tests = {
>   makeWithGuile = finalAttrs.finalPackage.override (o: { guileSupport = true; });
>   makeWithGuileInOverlay = (pkgs.extend (prev: final: {
>     # make sure that the override doesn't break bootstrapping
>     gnumake = gnumake.override { guileSupport = true; };
>   })).gnumake;
> }
> ```
> 
> That is assuming `gnumake =` is the correct way to trigger the problem in an overlay?

Sounds reasonable. I was not able to make it work as is (`finalAttrs.finalPackage.override` complains about missing `override` attribute)), but I'll spend some time to wrap my head around `finalAttrs`.

> Other than that, I haven't done a ton of bootstrapping related work, so I'd appreciate another review, as `inBootstrap` is a new solution to a problem that we must have solved before.

I don't think use of `override` is solved (maybe `overrideAttrs` is somehow less affected). Similar failure for `glibc`:

```
$ nix build --impure --expr 'with import ./. {}; glibc.override { withGd = true; }'
error: anonymous function at /home/slyfox/dev/git/nixpkgs-master/pkgs/build-support/fetchurl/boot.nix:5:1 called with unexpected argument 'nativeBuildInputs'

       at /home/slyfox/dev/git/nixpkgs-master/pkgs/build-support/fetchzip/default.nix:26:2:

           25| lib.warnIf (extraPostFetch != "") "use 'postFetch' instead of 'extraPostFetch' with 'fetchzip' and 'fetchFromGitHub'."
           26| (fetchurl (let
             |  ^
           27|   tmpFilename =
(use '--show-trace' to show detailed location information)
```

Or for `gcc`:

```
$ nix build --impure --expr 'with import ./. {}; gcc.cc.override { langAda = true; }'
error: anonymous function at /home/slyfox/dev/git/nixpkgs-master/pkgs/build-support/fetchurl/boot.nix:5:1 called with unexpected argument 'postFetch'

       at /home/slyfox/dev/git/nixpkgs-master/pkgs/build-support/fetchpatch/default.nix:31:1:

           30| in
           31| lib.throwIfNot (excludes == [] || includes == [])
             | ^
           32|   "fetchpatch: cannot use excludes and includes simultaneously"
(use '--show-trace' to show detailed location information)
```

Those usually get worked around by introducing a new top-level attribute like:

```nix
glibc_memusage = callPackage ../development/libraries/glibc {
  withGd = true;
};

  gnat12 = wrapCC (gcc12.cc.override {
    name = "gnat";
    langAda = true;
   ...
```
