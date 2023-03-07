From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders.writeShellApplication: use unwrapped shellcheck
Date: Tue, 07 Mar 2023 20:03:34 +0000
Message-ID: <220030.rc1128496700@nixpkgs.nixlore.dev>
In-Reply-To: <220030.patch.b1e6e553faf3@nixpkgs.nixlore.dev>
References: <220030@nixpkgs.nixlore.dev> <220030.patch.b1e6e553faf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220030#discussion_r1128496700
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -341,7 +341,9 @@ rec {
>          if checkPhase == null then ''
>            runHook preCheck
>            ${stdenv.shellDryRun} "$target"
> -          ${lib.getExe shellcheck} "$target"
> +          # use shellcheck which does not include docs
> +          # pandoc takes long to build and documentation isn't needed for in nixpkgs usage
> +          ${lib.getExe (haskell.lib.compose.justStaticExecutables shellcheck.unwrapped)} "$target"

I now partially understand the motivation for using `shellcheck.unwrapped` here, but I'm not convinced this is the best approach.
`(haskell.lib.compose.justStaticExecutables shellcheck.unwrapped)` is duplicated from the corresponding line in `pkgs/development/tools/shellcheck/default.nix`. Why not add something like `unwrapped-bin = haskell.lib.compose.justStaticExecutables shellcheck;` as a new passthru attribute over there?
That way `trivial-builders` also won't need the `haskell` argument.
