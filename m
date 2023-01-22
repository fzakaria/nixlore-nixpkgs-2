From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.denops-vim: init at 2023-01-20
Date: Sun, 22 Jan 2023 18:26:00 +0000
Message-ID: <212044.rc1083519421@nixpkgs.nixlore.dev>
In-Reply-To: <212044.rc1083391119@nixpkgs.nixlore.dev>
References: <212044@nixpkgs.nixlore.dev> <212044.rc1083391119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212044#discussion_r1083519421
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -338,6 +338,10 @@ self: super: {
>      dependencies = with self; [ nvim-yarp ];
>    });
>  
> +  denops-vim = super.denops-vim.overrideAttrs (old: {
> +    dependencies = with self; [ deno ];

might be better to patch this line instead: https://github.com/vim-denops/denops.vim/blob/44baa0666e69976dd82311a67a220c7f71273368/autoload/denops.vim#L21, note that we usually prefer `substituteInPlace` for the simplicity, but you can use whatever you want to use

we can also just not patch it and require the user to install deno themselves

> it was also mentioned in the original pr that it tries to write in the nix store, can you check whether that is still the case?

this is what I'm more worried about
