From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2022-07-21
Date: Mon, 25 Jul 2022 16:15:02 +0000
Message-ID: <182386.rc929065721@nixpkgs.nixlore.dev>
In-Reply-To: <182386@nixpkgs.nixlore.dev>
References: <182386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182386#discussion_r929065721
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysaml2/default.nix b/pkgs/development/python-modules/pysaml2/default.nix
> @@ -21,7 +22,16 @@
> [...]
> +  pymongo3 = pymongo.overridePythonAttrs(old: rec {
> +    version = "3.12.3";
> +    src = fetchPypi {
> +      pname = "pymongo";
> +      inherit version;
> +      sha256 = "sha256-ConK3ABipeU2ZN3gQ/bAlxcrjBxfAJRJAJUoL/mZWl8=";
> +    };
> +  });

We don't override packages inside python-modules, because it is easily results in conflicts when multiple packages depend on different versions while only one can claim the name inside the python environment.

If you want to fix matrix-synapse OTOH, an override there would be acceptable.
