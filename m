From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimUtils: buildVimPluginFrom2Nix renamed to buildVimPlugin
Date: Wed, 27 Sep 2023 16:26:56 +0000
Message-ID: <257487.rc1338882260@nixpkgs.nixlore.dev>
In-Reply-To: <257487.rc1338777847@nixpkgs.nixlore.dev>
References: <257487@nixpkgs.nixlore.dev> <257487.rc1338777847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257487#discussion_r1338882260
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix b/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix
> @@ -16,8 +16,8 @@ rec {
>      , namePrefix ? "vimplugin-"
>      , src
>      , unpackPhase ? ""
> -    , configurePhase ? ""
> -    , buildPhase ? ""
> +    , configurePhase ? ":"
> +    , buildPhase ? ":"

as I thought, these are not equivalent: `buildPhase ? ""` triggers the default builder so it will start building the default target of any Makefile, for instance aerial.nvim build will fail because it requires a whole new bunch of dependencies https://github.com/stevearc/aerial.nvim/blob/master/Makefile . I've put the default `buildPhase ? ":"` that skips the phase. It changes the behavior of buildVimPlugin but I dont think many use/need the current behavior. We can revisit before release if there are complaints.
