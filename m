From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.meraki: init at 1.30.0
Date: Tue, 04 Apr 2023 23:18:14 +0000
Message-ID: <222268.rc1157855744@nixpkgs.nixlore.dev>
In-Reply-To: <222268.patch.c15de9948fa6@nixpkgs.nixlore.dev>
References: <222268@nixpkgs.nixlore.dev> <222268.patch.c15de9948fa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222268#discussion_r1157855744
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/meraki/default.nix b/pkgs/development/python-modules/meraki/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    hash = "sha256-s26xGwWSWB+qpOTUe8IYo53ywYOaaUWjDznFqpmRlak=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    aiohttp
> +    requests
> +    setuptools
> +  ] ++ typer.optional-dependencies.all;

The only dependencies I see actually referenced as required at runtime by `setup.py` are `aiohttp` and `requests`. Does this really need `setuptools` in `propagatedBuildInputs` and does it need the `typer` deps at all? (I don't see them referenced even in the development `requirements.txt` file in their repo)
