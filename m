From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] czkawka: 3.2.0 -> 3.3.0
Date: Sat, 20 Nov 2021 14:56:34 +0000
Message-ID: <146757.rc753682689@nixpkgs.nixlore.dev>
In-Reply-To: <146757.patch.cf4d43c1c556@nixpkgs.nixlore.dev>
References: <146757@nixpkgs.nixlore.dev> <146757.patch.cf4d43c1c556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146757#discussion_r753682689
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/czkawka/default.nix b/pkgs/tools/misc/czkawka/default.nix
> @@ -36,10 +36,20 @@ rustPlatform.buildRustPackage rec {
> [...]
> +    if [[ "$("$out/bin/${pname}_cli" --version)" == "${pname} ${version}" ]]; then
> +      echo '${pname} smoke check passed'
> +    else
> +      echo '${pname} smoke check failed'
> +      return 1
> +    fi
> +  '';
> +

:heart: I like this smoke check! It should also run the `preInstallCheck` / `postInstallCheck` hooks since this is overriding `installCheckPhase`. See https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md.

You could also just use `postInstallCheck` to avoid overriding `installCheckPhase` -- I think the default `installCheckPhase` will try to run `make installcheck` though, so it's probably better to override it.

*Outside of this PR*: I wonder if it would be useful to generalize something like this into a hook. I've noticed a bunch of packages where the version number didn't get set properly and this is just a nice sanity check to have in general.
