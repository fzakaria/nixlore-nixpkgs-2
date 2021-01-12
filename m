From: "kevingriffin" <kevingriffin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: native environment
Date: Tue, 12 Jan 2021 11:28:56 +0000
Message-ID: <108947.rc555702442@nixpkgs.nixlore.dev>
In-Reply-To: <108947.rc555288951@nixpkgs.nixlore.dev>
References: <108947@nixpkgs.nixlore.dev> <108947.rc555288951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108947#discussion_r555702442
X-GitHub-Login: kevingriffin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -13,6 +13,22 @@ let
> [...]
> +  envShellInit = pkgs.writeText "shellInit" cfge.shellInit;
> +
> +  envLoginShellInit = pkgs.writeText "loginShellInit" cfge.loginShellInit;
> +
> +  envInteractiveShellInit = pkgs.writeText "interactiveShellInit" cfge.interactiveShellInit;
> +
> +  sourceEnv = useTranslated: path:
> +  if useTranslated then

Do you prefer internalizing the configuration check? It's true the parameter never takes on another value. I'll make this change.
