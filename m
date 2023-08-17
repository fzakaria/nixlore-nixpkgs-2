From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.irctokens: 2.0.1 -> 2.0.2, python3Packages.ircstates: 0.11.8 -> 0.12.1, python3Packages.ircrobots: 0.4.6 -> 0.6.6
Date: Thu, 17 Aug 2023 14:57:39 +0000
Message-ID: <249740.rc1297349508@nixpkgs.nixlore.dev>
In-Reply-To: <249740.patch.c7ca9e5ffb09@nixpkgs.nixlore.dev>
References: <249740@nixpkgs.nixlore.dev> <249740.patch.c7ca9e5ffb09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249740#discussion_r1297349508
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ircstates/default.nix b/pkgs/development/python-modules/ircstates/default.nix
> @@ -4,24 +4,33 @@
> [...]
> +    sed -iE 's/freezegun.*/freezegun/' requirements.txt
> +    sed -iE 's/cachetools.*/cachetools/' requirements.txt
> +  '';
> +
>    propagatedBuildInputs = [
>      irctokens
>      pendulum
> +    freezegun

This is a tests only dependency and should go in `nativeCheckInputs`.
