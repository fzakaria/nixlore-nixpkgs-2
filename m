From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.denops-vim: init at 2023-01-20
Date: Sun, 22 Jan 2023 06:02:38 +0000
Message-ID: <212044.rc1083395939@nixpkgs.nixlore.dev>
In-Reply-To: <212044.rc1083391119@nixpkgs.nixlore.dev>
References: <212044@nixpkgs.nixlore.dev> <212044.rc1083391119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212044#discussion_r1083395939
X-GitHub-Login: tomodachi94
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

> Yes, and adding it to dependencies wouldn't add it to PATH

Is there an easy way to set an option from a package? We can set Deno's location by setting `g:denops#deno` to a full path.

Alternatively, is there a way to ensure that a package's binaries are on `$PATH` for a plugin?
