From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] changedetection-io: init at 0.39.20.4
Date: Wed, 19 Oct 2022 18:51:52 +0000
Message-ID: <196488.rc999827370@nixpkgs.nixlore.dev>
In-Reply-To: <196488.rc998966031@nixpkgs.nixlore.dev>
References: <196488@nixpkgs.nixlore.dev> <196488.rc998966031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196488#discussion_r999827370
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -0,0 +1,214 @@
> [...]
> +  format = "setuptools";
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "microsoft";
> +    repo = "playwright-python";
> +    rev = "v${version}";
> +    # if setuptools_scm is not listing files via git almost all python files are excluded

It misses a lot files from https://github.com/microsoft/playwright-python/tree/main/playwright which are important for changedetection-io to work. I don't fully understand why and lack the knowledge of setuptools-scm to work around this.
