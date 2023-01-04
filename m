From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins: Add mason-{nvim,lspconfig-nvim,tool-installer-nvim}
Date: Wed, 04 Jan 2023 00:15:13 +0000
Message-ID: <183115.rc1061049611@nixpkgs.nixlore.dev>
In-Reply-To: <183115.rc1061047031@nixpkgs.nixlore.dev>
References: <183115@nixpkgs.nixlore.dev> <183115.rc1061047031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183115#discussion_r1061049611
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

I think we can safely remove this override since they are common tools, reading through the source code I think patching might be hard to do, and there is not much else we can do at the moment without https://github.com/NixOS/nixpkgs/pull/208029
