From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: split helptag generation into a hook
Date: Fri, 03 Sep 2021 21:02:57 +0000
Message-ID: <136601.rc702159335@nixpkgs.nixlore.dev>
In-Reply-To: <136601.patch.8b0fc1f7f5fd@nixpkgs.nixlore.dev>
References: <136601@nixpkgs.nixlore.dev> <136601.patch.8b0fc1f7f5fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136601#discussion_r702159335
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/vim-utils.nix b/pkgs/misc/vim-plugins/vim-utils.nix
> @@ -485,7 +486,18 @@ rec {
> [...]
> +      substitutions = {
> +        vimBinary = "${vim}/bin/vim";
> +        inherit rtpPath;
> +      };
> +    } ./vim-gen-doc-hook.sh) {};
> +
> +  inherit (import ./build-vim-plugin.nix { inherit lib stdenv rtpPath vim vimGenDocHook; })
> +    buildVimPlugin buildVimPluginFrom2Nix;

since you brought in callPackage (I'm assuming from the vimPlugins scope), you should be able to do 
```suggestion
  inherit (callPackage ./build-vim-plugin.nix { inherit rtpPath vim vimGenDocHook; })
    buildVimPlugin buildVimPluginFrom2Nix;
```

but it's not like it's strictly nicer, so I'm largely indifferent
