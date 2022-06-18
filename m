From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: use lua derivation if it exists
Date: Sat, 18 Jun 2022 19:42:22 +0000
Message-ID: <178180.rc901009303@nixpkgs.nixlore.dev>
In-Reply-To: <178180.patch.eff864d58067@nixpkgs.nixlore.dev>
References: <178180@nixpkgs.nixlore.dev> <178180.patch.eff864d58067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178180#discussion_r901009303
X-GitHub-Login: pennae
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

while it's not a problem here this is generally not a great pattern. the `x` in `inherit (x) ys ...` is evaluated indepdently for every `y`, so adding something here would evaluate the whole thing many times
