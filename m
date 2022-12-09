From: "avh4" <avh4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm-format: disable checks
Date: Fri, 09 Dec 2022 19:06:52 +0000
Message-ID: <205286.rc1044754539@nixpkgs.nixlore.dev>
In-Reply-To: <205286.rc1044385114@nixpkgs.nixlore.dev>
References: <205286@nixpkgs.nixlore.dev> <205286.rc1044385114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205286#discussion_r1044754539
X-GitHub-Login: avh4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
> @@ -37,6 +37,7 @@ let
>        */
>        elm-format = justStaticExecutables (overrideCabal (drv: {
>          jailbreak = true;
> +        doCheck = assert (drv.version == "0.8.5"); false; # golden tests fail with optparse-applicative 0.17

As noted here https://github.com/NixOS/nixpkgs/pull/202022#issuecomment-1343798674 currently the failure is in the usage help due to the jailbreak of optparse-applicative.

Given the goal of fixing `haskell-updates` with limited volunteer time by Dec 22, I think this quick fix is reasonable.  I guess the risk is that some other future jailbreak could break something more critical 🤷.  I should have elm-format 0.8.6 released in Jan or Feb, which will upgrade optparse-applicative and fix the tests upstream.

That said, anyone wants to put in the work to do a different fix here, I'd support that too :)
