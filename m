From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ruff-lsp: 0.0.24 -> 0.0.27
Date: Mon, 15 May 2023 10:52:10 +0000
Message-ID: <231968.c1547630673@nixpkgs.nixlore.dev>
In-Reply-To: <231968@nixpkgs.nixlore.dev>
References: <231968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231968#issuecomment-1547630673
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it make sense to add ruff-lsp as as passthru.test for ruff? That makes ofBorg build ruff and run its tests.
>
> ```diff
> diff --git a/pkgs/development/tools/ruff/default.nix b/pkgs/development/tools/ruff/default.nix
> index b1d4e87a4bfd..a8c9866392e9 100644
> --- a/pkgs/development/tools/ruff/default.nix
> +++ b/pkgs/development/tools/ruff/default.nix
> @@ -5,6 +5,9 @@
>  , installShellFiles
>  , stdenv
>  , darwin
> +
> +# tests
> +, ruff-lsp
>  }:
>  
>  rustPlatform.buildRustPackage rec {
> @@ -64,6 +67,10 @@ rustPlatform.buildRustPackage rec {
>        --zsh <($out/bin/ruff generate-shell-completion zsh)
>    '';
>  
> +  passthru.tests = {
> +    inherit ruff-lsp;
> +  };
> +
>    meta = with lib; {
>      description = "An extremely fast Python linter";
>      homepage = "https://github.com/charliermarsh/ruff";
> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> index 38c1dd12f3df..832ad0944dd8 100644
> --- a/pkgs/top-level/all-packages.nix
> +++ b/pkgs/top-level/all-packages.nix
> @@ -39236,7 +39236,9 @@ with pkgs;
>  
>    rucksack = callPackage ../development/tools/rucksack { };
>  
> -  ruff = callPackage ../development/tools/ruff { };
> +  ruff = callPackage ../development/tools/ruff {
> +    inherit (python3.pkgs) ruff-lsp;
> +  };
>  
>    sam-ba = callPackage ../tools/misc/sam-ba { };
>  
> ```
Should I add it to this pr?
