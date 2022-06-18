From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: use lua derivation if it exists
Date: Sat, 18 Jun 2022 21:18:01 +0000
Message-ID: <178180.rc901016787@nixpkgs.nixlore.dev>
In-Reply-To: <178180.rc901009303@nixpkgs.nixlore.dev>
References: <178180@nixpkgs.nixlore.dev> <178180.rc901009303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178180#discussion_r901016787
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
> @@ -184,4 +186,9 @@ in
>  {
>    inherit makeNeovimConfig;
>    inherit legacyWrapper;
> +
> +  inherit (callPackage ./build-neovim-plugin.nix {
> +    inherit (vimUtils) buildVimPluginFrom2Nix toVimPlugin;
> +    inherit buildLuarocksPackage;
> +  }) buildNeovimPluginFrom2Nix;

ha I had no idea thanks, I've removed the outer "inherit".
