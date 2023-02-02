From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] poetryPlugins.poetry-plugin-up: init at 0.2.1
Date: Thu, 02 Feb 2023 17:20:09 +0000
Message-ID: <213914.rc1094836790@nixpkgs.nixlore.dev>
In-Reply-To: <213914.rc1094835648@nixpkgs.nixlore.dev>
References: <213914@nixpkgs.nixlore.dev> <213914.rc1094835648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213914#discussion_r1094836790
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/poetry/default.nix b/pkgs/tools/package-management/poetry/default.nix
> @@ -16,120 +15,28 @@ let
> [...]
> -    maintainers = with maintainers; [ jakewaksbaum dotlambda ];
> -  };
> -}
> +  # pluginSelector is a function mapping pythonPackages to a list of plugins
> +  withPlugins = pluginSelector: python.pkgs.toPythonApplication (
> +  # e.g. poetry.withPlugins (ps: with ps; [ poetry-plugin-up ])
> +    python.pkgs.poetry.overridePythonAttrs (old: {
> +      propagatedBuildInputs = old.propagatedBuildInputs ++ pluginSelector python.pkgs;

Seems reasonable.
