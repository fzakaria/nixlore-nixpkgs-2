From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/heisenbridge: Init
Date: Mon, 25 Oct 2021 21:28:42 +0000
Message-ID: <142758.rc735981201@nixpkgs.nixlore.dev>
In-Reply-To: <142758.rc735175787@nixpkgs.nixlore.dev>
References: <142758@nixpkgs.nixlore.dev> <142758.rc735175787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142758#discussion_r735981201
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/heisenbridge.nix b/nixos/modules/services/misc/heisenbridge.nix
> @@ -0,0 +1,185 @@
> [...]
> +
> +        port = mkOption {
> +            type = types.port;
> +            description = "The port to listen on";
> +            default = 9898;
> +        };
> +
> +        needBindingCap = mkOption {

I'd also prefer setting this automatically, however the value of this also depends on options that are not necessarily mapped in the module (see the ident server flag for example).
