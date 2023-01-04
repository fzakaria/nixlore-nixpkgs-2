From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins: Add mason-{nvim,lspconfig-nvim,tool-installer-nvim}
Date: Wed, 04 Jan 2023 00:07:46 +0000
Message-ID: <183115.rc1061047031@nixpkgs.nixlore.dev>
In-Reply-To: <183115.patch.bc7d5cea0aa5@nixpkgs.nixlore.dev>
References: <183115@nixpkgs.nixlore.dev> <183115.patch.bc7d5cea0aa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183115#discussion_r1061047031
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -598,6 +600,18 @@ self: super: {
>      '';
>    });
>  
> +  mason-nvim = super.mason-nvim.overrideAttrs (old: {
> +    dependencies = with self; [ git curl gnutar gzip ];

I don't think this will work as expected
