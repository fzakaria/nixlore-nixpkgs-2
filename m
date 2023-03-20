From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balena-cli: fix linux binary with patchelf
Date: Mon, 20 Mar 2023 16:16:25 +0000
Message-ID: <222139.rc1142377241@nixpkgs.nixlore.dev>
In-Reply-To: <222139.rc1141973236@nixpkgs.nixlore.dev>
References: <222139@nixpkgs.nixlore.dev> <222139.rc1141973236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222139#discussion_r1142377241
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/balena-cli/default.nix b/pkgs/tools/admin/balena-cli/default.nix
> @@ -21,27 +21,63 @@ let
> [...]
>    };
> +in
> +stdenv.mkDerivation rec {
> +  pname = "balena-cli";
> +  inherit version src;
>  
>    installPhase = ''
> -    runHook preInstall

Very likely to be oversight. There is just too much details to check on reviews. And the amount of PRs for review is massive. There is an imbalance.

runHooks aren't added to pre/post phases, but only for main phases (buildPhase, checkPhase, installPhase etc.) which triggers pre/post phases. Because you are replacing the main phase (installPhase), hooks have to be manually added.

I think it is possible to improve on this. By not relying on main phases to run hooks. But then, something else would have to be used to mess with hooks. But that would be a thread on it's own.
