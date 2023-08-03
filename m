From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vte: use vte without any GUI dependencies
Date: Thu, 03 Aug 2023 18:22:48 +0000
Message-ID: <244335.rc1283565225@nixpkgs.nixlore.dev>
In-Reply-To: <244335.patch.b750f29165cb@nixpkgs.nixlore.dev>
References: <244335@nixpkgs.nixlore.dev> <244335.patch.b750f29165cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244335#discussion_r1283565225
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

1. Shouldn't this be a `cfg.package` to begin with?
2. Shouldn't we get rid of `null`ities?
