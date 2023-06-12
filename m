From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimUtils.buildNeovimPluginFrom2Nix: rename to buildNeovimPlugin
Date: Mon, 12 Jun 2023 02:06:36 +0000
Message-ID: <237244.rc1226016456@nixpkgs.nixlore.dev>
In-Reply-To: <237244.patch.9fa105c8064c@nixpkgs.nixlore.dev>
References: <237244@nixpkgs.nixlore.dev> <237244.patch.9fa105c8064c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237244#discussion_r1226016456
X-GitHub-Login: figsoda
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

can we move this into the `let-in` instead so we don't have to use `rec`?
