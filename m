From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: makeWrapper buildInputs to nativeBuildInputs, makeWrapper: use proper shell when cross-compiling
Date: Sun, 14 Mar 2021 08:07:21 +0000
Message-ID: <112276.rc593860391@nixpkgs.nixlore.dev>
In-Reply-To: <112276.patch.e03c068af5c9@nixpkgs.nixlore.dev>
References: <112276@nixpkgs.nixlore.dev> <112276.patch.e03c068af5c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112276#discussion_r593860391
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/macvim-configurable.nix b/pkgs/applications/editors/vim/macvim-configurable.nix
> @@ -29,7 +29,7 @@ let
>            "/Applications/MacVim.app/Contents/MacOS"
>            "/Applications/MacVim.app/Contents/bin"
>          ];
> -        buildInputs = [ makeWrapper ];
> +        nativeBuildInputs = [ makeWrapper ];

This is a `buildEnv` (which doesn't support `nativeBuildInputs`). I can submit a PR to revert the change in this file, but I wonder if other packages were broken this way as well, and whether `buildEnv` should perhaps support `nativeBuildInputs` after all?
