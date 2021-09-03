From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: split helptag generation into a hook
Date: Fri, 03 Sep 2021 22:12:26 +0000
Message-ID: <136601.rc702180738@nixpkgs.nixlore.dev>
In-Reply-To: <136601.rc702159335@nixpkgs.nixlore.dev>
References: <136601@nixpkgs.nixlore.dev> <136601.rc702159335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136601#discussion_r702180738
X-GitHub-Login: teto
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

thanks for the review. As you mention, it doesn't look strictly nicer so I will pass to avoid having to recheck everything
