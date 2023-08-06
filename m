From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vte: use vte without any GUI dependencies
Date: Sun, 06 Aug 2023 22:58:44 +0000
Message-ID: <244335.rc1285272707@nixpkgs.nixlore.dev>
In-Reply-To: <244335.rc1283565225@nixpkgs.nixlore.dev>
References: <244335@nixpkgs.nixlore.dev> <244335.rc1283565225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244335#discussion_r1285272707
X-GitHub-Login: AndersonTorres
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

[it doesn't work this  way I suppose](https://github.com/NixOS/nixpkgs/blob/5c5bdd7b938b0e055e980faa95f6fab1a2112fab/pkgs/development/libraries/vte/default.nix#L76)
