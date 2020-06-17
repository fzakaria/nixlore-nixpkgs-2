From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-typescript: Init at 2020-06-06
Date: Wed, 17 Jun 2020 17:04:06 +0000
Message-ID: <89553.rc441695581@nixpkgs.nixlore.dev>
In-Reply-To: <89553.rc441694640@nixpkgs.nixlore.dev>
References: <89553@nixpkgs.nixlore.dev> <89553.rc441694640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89553#discussion_r441695581
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -711,6 +711,35 @@ self: super: {
> [...]
> +                  --output $out/node-packages.nix \
> +                  --node-env $out/node-env.nix \
> +                  --composition $out/default.nix
> +       ''
> +     ) {});
> +   in
> +     super.nvim-typescript.overrideAttrs(old: {
> +       buildInputs = [ nodejs ];

It needs nodejs to run `npm run build` though
