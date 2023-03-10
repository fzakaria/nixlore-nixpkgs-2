From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders.writeShellApplication: use unwrapped shellcheck
Date: Fri, 10 Mar 2023 21:21:40 +0000
Message-ID: <220030.rc1132900848@nixpkgs.nixlore.dev>
In-Reply-To: <220030.rc1128496700@nixpkgs.nixlore.dev>
References: <220030@nixpkgs.nixlore.dev> <220030.rc1128496700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220030#discussion_r1132900848
X-GitHub-Login: Artturin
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

wrappers should usually have their unwrapped version in their passthru so i think this is fine the way it is
