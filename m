From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] use subcommands in plugin updaters
Date: Mon, 10 Apr 2023 18:04:51 +0000
Message-ID: <223164.rc1161949019@nixpkgs.nixlore.dev>
In-Reply-To: <223164.patch.15b6c8bfc0fe@nixpkgs.nixlore.dev>
References: <223164@nixpkgs.nixlore.dev> <223164.patch.15b6c8bfc0fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223164#discussion_r1161949019
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/get-plugins.nix b/pkgs/applications/editors/vim/plugins/get-plugins.nix
> @@ -0,0 +1,20 @@
> +with import <localpkgs> {};
> +let
> +  inherit (vimUtils.override {inherit vim;}) buildVimPluginFrom2Nix;
> +  inherit (neovimUtils) buildNeovimPluginFrom2Nix;
> +
> +  generated = callPackage ./pkgs/applications/editors/vim/plugins/generated.nix {

would this work when you are `cd`ed into the dirctory?
