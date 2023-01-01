From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.vim-mediawiki-editor: init at 2022-10-29
Date: Sun, 01 Jan 2023 20:42:30 +0000
Message-ID: <208664.rc1059793258@nixpkgs.nixlore.dev>
In-Reply-To: <208664.rc1059792812@nixpkgs.nixlore.dev>
References: <208664@nixpkgs.nixlore.dev> <208664.rc1059792812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208664#discussion_r1059793258
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -669,6 +670,10 @@ self: super: {
>      dontBuild = true;
>    });
>  
> +  vim-mediawiki-editor = super.vim-mediawiki-editor.overrideAttrs (old: {
> +    dependencies = with self; [ python310Packages.mwclient ];

Yep, nice catch. Added in the latest push.
