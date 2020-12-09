From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.soco: fixup and adopt
Date: Wed, 09 Dec 2020 12:27:08 +0000
Message-ID: <106405.rc539264746@nixpkgs.nixlore.dev>
In-Reply-To: <106405.rc538995038@nixpkgs.nixlore.dev>
References: <106405@nixpkgs.nixlore.dev> <106405.rc538995038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106405#discussion_r539264746
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/soco/default.nix b/pkgs/development/python-modules/soco/default.nix
> @@ -1,29 +1,54 @@
> [...]
> +  # running linting and coverage tests, but alas
> +  postPatch = ''
> +    sed -i "/black/d" ./requirements-dev.txt
> +    sed -i "/pylint/d" ./requirements-dev.txt
> +    sed -i "/pytest-cov/d" ./requirements-dev.txt
> +  '';
> +
>    propagatedBuildInputs = [ xmltodict requests toml ];

Reformat `propagatedBuildInputs` in the  same fashion you did for `checkInputs`. Sorry that wasn't clear.
