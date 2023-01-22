From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.denops-vim: init at 2023-01-20
Date: Sun, 22 Jan 2023 05:02:33 +0000
Message-ID: <212044.rc1083391578@nixpkgs.nixlore.dev>
In-Reply-To: <212044.rc1083391119@nixpkgs.nixlore.dev>
References: <212044@nixpkgs.nixlore.dev> <212044.rc1083391119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212044#discussion_r1083391578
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

Yes, and adding it to `dependencies` wouldn't add it to `PATH`

it was also mentioned in the original pr that `it tries to write in the nix store`, can you check whether that is still the case?
