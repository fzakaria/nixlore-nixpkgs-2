From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/heisenbridge: Init
Date: Mon, 25 Oct 2021 21:27:10 +0000
Message-ID: <142758.rc735980304@nixpkgs.nixlore.dev>
In-Reply-To: <142758.rc735175417@nixpkgs.nixlore.dev>
References: <142758@nixpkgs.nixlore.dev> <142758.rc735175417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142758#discussion_r735980304
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/heisenbridge.nix b/nixos/modules/services/misc/heisenbridge.nix
> @@ -0,0 +1,185 @@
> [...]
> +
> +        needBindingCap = mkOption {
> +            type = types.bool;
> +            description = "Whether the daemon needs to bind to ports below 1024 (e.g. for the ident service)";
> +            default = false;
> +        };
> +
> +        debug = mkOption {

Actually, we do `if cfg.debug then "-vvv" else "-v"` at the bottom, which is not intuitive.

On a historical note, I planned to map all settings through options first. Then I was too lazy to deal with the identity server and added `extraArgs` instead, and then I realized that this may be worth having either way. Now I'm a bit undecided on how exhaustively we should map options.
