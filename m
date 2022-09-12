From: "gbpdt" <gbpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.apache-airflow: bump to 2.3.4 and fix
Date: Mon, 12 Sep 2022 08:24:49 +0000
Message-ID: <188306.rc968124667@nixpkgs.nixlore.dev>
In-Reply-To: <188306.rc967532723@nixpkgs.nixlore.dev>
References: <188306@nixpkgs.nixlore.dev> <188306.rc967532723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188306#discussion_r968124667
X-GitHub-Login: gbpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apache-airflow/default.nix b/pkgs/development/python-modules/apache-airflow/default.nix
> @@ -102,6 +122,13 @@ let
> [...]
>  
> +  # Import generated file with metadata for provider dependencies and imports.
> +  # Enable additional providers using enabledProviders above.
> +  providers = import ./providers.nix;
> +  getProviderDeps = provider: map (dep: python.pkgs.${dep}) providers.${provider}.deps;
> +  getProviderImports = provider: providers.${provider}.imports;
> +  providerDependencies = lib.concatMap getProviderDeps enabledProviders;
> +  providerImports = lib.concatMap getProviderImports enabledProviders;

I'm again following the prior art in Home Assistant.  My hope was to minimise the amount of logic generating Nix code from Python, and do as much of it in Nix as possible.
