From: "enderger" <enderger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.tup: init at 0.7.11
Date: Sun, 30 Jan 2022 00:58:18 +0000
Message-ID: <157205.rc795111077@nixpkgs.nixlore.dev>
In-Reply-To: <157205.rc795106021@nixpkgs.nixlore.dev>
References: <157205@nixpkgs.nixlore.dev> <157205.rc795106021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157205#discussion_r795111077
X-GitHub-Login: enderger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -643,6 +644,23 @@ self: super: {
> [...]
> +      '';
> +    in
> +    buildVimPluginFrom2Nix {
> +      inherit (tup) pname version src;
> +      preInstall = ''
> +        mkdir vim-plugin && cd vim-plugin
> +        mkdir syntax && cp ../contrib/syntax/tup.vim ./syntax/tup.vim
> +        mkdir ftdetect && cp "${ftdetect}" ./ftdetect/tup.vim

I've had to modify these changes, as using cd is needed to avoid copying all of Tup into the vim plugin (among a few minor fixes).
