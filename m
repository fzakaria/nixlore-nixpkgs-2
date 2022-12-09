From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm-format: disable checks
Date: Fri, 09 Dec 2022 11:58:06 +0000
Message-ID: <205286.rc1044385114@nixpkgs.nixlore.dev>
In-Reply-To: <205286.patch.678b3134ac37@nixpkgs.nixlore.dev>
References: <205286@nixpkgs.nixlore.dev> <205286.patch.678b3134ac37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205286#discussion_r1044385114
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
> @@ -37,6 +37,7 @@ let
>        */
>        elm-format = justStaticExecutables (overrideCabal (drv: {
>          jailbreak = true;
> +        doCheck = assert (drv.version == "0.8.5"); false; # golden tests fail with optparse-applicative 0.17

is it safe to just skip the golden test? Elm format producing different result than expected would not be desirable.
