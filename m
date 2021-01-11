From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: native environment
Date: Mon, 11 Jan 2021 19:32:55 +0000
Message-ID: <108947.rc555288951@nixpkgs.nixlore.dev>
In-Reply-To: <108947.patch.1ef2f2924b4c@nixpkgs.nixlore.dev>
References: <108947@nixpkgs.nixlore.dev> <108947.patch.1ef2f2924b4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108947#discussion_r555288951
X-GitHub-Login: cole-h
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

```suggestion
  sourceEnv = path:
  if cfg.useBabelfish then
```
