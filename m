From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimUtils.buildNeovimPluginFrom2Nix: rename to buildNeovimPlugin
Date: Mon, 12 Jun 2023 07:45:43 +0000
Message-ID: <237244.rc1226223768@nixpkgs.nixlore.dev>
In-Reply-To: <237244.rc1226016456@nixpkgs.nixlore.dev>
References: <237244@nixpkgs.nixlore.dev> <237244.rc1226016456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237244#discussion_r1226223768
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
> @@ -194,12 +194,13 @@ let
> [...]
> +rec {
>    inherit makeNeovimConfig;
>    inherit generateProviderRc;
>    inherit legacyWrapper;
>  
> -  buildNeovimPluginFrom2Nix = callPackage ./build-neovim-plugin.nix {
> +  buildNeovimPluginFrom2Nix = lib.warn "buildNeovimPluginFrom2Nix was renamed to buildNeovimPlugin" buildNeovimPlugin;
> +  buildNeovimPlugin = callPackage ./build-neovim-plugin.nix {

I hesitated to so, glad you suggest it :D
