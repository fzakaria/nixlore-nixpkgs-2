From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vte: use vte without any GUI dependencies
Date: Mon, 07 Aug 2023 17:54:08 +0000
Message-ID: <244335.rc1286216958@nixpkgs.nixlore.dev>
In-Reply-To: <244335.rc1283565225@nixpkgs.nixlore.dev>
References: <244335@nixpkgs.nixlore.dev> <244335.rc1283565225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244335#discussion_r1286216958
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/vte.nix b/nixos/modules/config/vte.nix
> @@ -9,7 +7,7 @@ let
>    vteInitSnippet = ''
>      # Show current working directory in VTE terminals window title.
>      # Supports both bash and zsh, requires interactive shell.
> -    . ${pkgs.vte}/etc/profile.d/vte.sh
> +    . ${pkgs.vte.override { gtkVersion = null; }}/etc/profile.d/vte.sh

I forgot to cherry-pick a commit into the PR.



> Shouldn't this be a `cfg.package` to begin with?

I don't know, could be maybe.

> Shouldn't we get rid of nullities?

For overwriting packages but this is more like an enum, so it should be fine.
