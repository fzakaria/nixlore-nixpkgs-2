From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.phpactor: init at 2023.01.21
Date: Sun, 30 Apr 2023 15:00:46 +0000
Message-ID: <229129.rc1181245304@nixpkgs.nixlore.dev>
In-Reply-To: <229129.patch.de89bbe3e907@nixpkgs.nixlore.dev>
References: <229129@nixpkgs.nixlore.dev> <229129.patch.de89bbe3e907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229129#discussion_r1181245304
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -777,6 +778,14 @@ self: super: {
> 
>    inherit parinfer-rust;
> 
> +  phpactor = buildVimPluginFrom2Nix {
> +    inherit (phpactor) pname src meta version;
> +    postPatch = ''
> +      substituteInPlace plugin/phpactor.vim \
> +        --replace "g:phpactorpath = expand('<sfile>:p:h') . '/..'" "g:phpactorpath = '${phpactor}'"

I have no experience with Vim plugin, but I see that you're replacing a path with the path to phpactor.
Therefore, shouldn't that path be `${phpactor}/bin/phpactor` ?
