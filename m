From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python39Packages.nest-asyncio: 1.5.4 -> 1.5.5
Date: Wed, 27 Apr 2022 17:10:46 +0000
Message-ID: <170517.rc860049013@nixpkgs.nixlore.dev>
In-Reply-To: <170517.patch.45986a45c091@nixpkgs.nixlore.dev>
References: <170517@nixpkgs.nixlore.dev> <170517.patch.45986a45c091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170517#discussion_r860049013
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/augmax/default.nix b/pkgs/development/python-modules/augmax/default.nix
> @@ -19,13 +22,22 @@ buildPythonPackage rec {
> [...]
>    # augmax does not have any tests at the time of writing (2022-02-19), but
>    # jaxlib is necessary for the pythonImportsCheckPhase.
> -  checkInputs = [ jaxlib ];
> +  checkInputs = [
> +    jaxlib
> +  ];
> +
> +  doCheck = false;

why disable the test suite?
