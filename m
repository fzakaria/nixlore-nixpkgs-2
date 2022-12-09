From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm-format: disable checks
Date: Fri, 09 Dec 2022 19:13:04 +0000
Message-ID: <205286.rc1044758366@nixpkgs.nixlore.dev>
In-Reply-To: <205286.rc1044385114@nixpkgs.nixlore.dev>
References: <205286@nixpkgs.nixlore.dev> <205286.rc1044385114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205286#discussion_r1044758366
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
> @@ -37,6 +37,7 @@ let
>        */
>        elm-format = justStaticExecutables (overrideCabal (drv: {
>          jailbreak = true;
> +        doCheck = assert (drv.version == "0.8.5"); false; # golden tests fail with optparse-applicative 0.17

(that's why I added `assert (drv.version == "0.8.5")`: the tests are only known to be safely ignorable on this version)
