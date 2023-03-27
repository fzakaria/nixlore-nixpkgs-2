From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.coq_nvim: add python dependencies
Date: Mon, 27 Mar 2023 11:49:49 +0000
Message-ID: <223056.rc1149197207@nixpkgs.nixlore.dev>
In-Reply-To: <223056.rc1148436231@nixpkgs.nixlore.dev>
References: <223056@nixpkgs.nixlore.dev> <223056.rc1148436231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223056#discussion_r1149197207
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -301,6 +301,45 @@ self: super: {
> [...]
> +        doCheck = true;
> +      })
> +    ];
> +
> +    # We need some patches so it stops complaining about not being in a venv
> +    postPatch = ''
> +      substituteInPlace coq/consts.py \
> +        --replace "VARS = TOP_LEVEL / \".vars\"" "VARS = Path.home() / \".cache/home/vars\"";

`~/.cache/home/vars` seems like a too generic folder

What about ~`/.cache/coq_nvim/vars`?
