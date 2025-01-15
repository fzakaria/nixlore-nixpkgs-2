From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Wed, 15 Jan 2025 23:05:07 +0000
Message-ID: <234651.rc1917450413@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1916804872@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1916804872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1917450413
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -730,4 +732,198 @@ rec {
> [...]
> +    : `transformDrv`: Function to apply to the result derivation (default to `lib.id`)
> +
> +    `mkDerivationBase`
> +    : Base build helper, the `mkDerivation`-like build helper to extend
> +
> +    `attrsOverlay`
> +    : An overlay of attribute set, like the one taken by [overrideAttrs](#sec-pkg-overrideAttrs).
> +    : It is the implementation detail of the result build helper.

> So you can see that it _must_ accept all the attributes that are passed to the derivation initially, such as `version`, `pname`, `src`, etc.
> 
> The function arg stuff is absolutely fine with no ellipsis; but due to the usecase, the actual callers are not.

Most build helpers, especially those language- and framework-specific ones, do require ellipsis, as most of the attributes are expected to pass all the way down `stdenv.mkDeriavtion`. However, some other build helpers, such as trivial build helpers and fetchers, tend to limit the argument they accept to make typos discoverable. Some provide an `derivationArgs` attribute to accept extra attributes to pass down.

Let's say we would like to implement something like `fetchFromGitHub` with `lib.extendMkDerivation`. As we now probably don't need to support something other than `hash`, we don't need the ellipses. Assuming `fetchGit` would take fixed-point arguments, the code would be as follows:

```nix
{
  lib,
  fetchgit,
};
lib.extendMkDerivation {
  constructDrv = fetchgit;
  extendDerivation =
    finalAttrs:
    {
      owner,
      repo,
      rev ? null,
      tag ? null,
      name ? "source",
      githubBase ? "github.com"
      passthru ? { },
      meta ? { },
    }:
    {
      inherit
        name
        ;
      url = "https://${githubBase}/${owner}/${repo}.git";
      passthru = {
        inherit
          owner
          repo
          ;
      } // passthru;
    };
  removedArgNames = [
    "githubBase"
    "owner"
    "repo"
  ];
}
```
