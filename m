From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nats: init
Date: Sat, 26 Jun 2021 18:50:30 +0000
Message-ID: <128189.rc659211216@nixpkgs.nixlore.dev>
In-Reply-To: <128189.rc659203574@nixpkgs.nixlore.dev>
References: <128189@nixpkgs.nixlore.dev> <128189.rc659203574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128189#discussion_r659211216
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nats.nix b/nixos/modules/services/networking/nats.nix
> @@ -0,0 +1,174 @@
> [...]
> +          The data directory.
> +        '';
> +      };
> +
> +      settings = mkOption {
> +        default = { };
> +        type = types.submodule {
> +          freeformType = with lib.types; attrsOf anything;

I wasn't aware of `pkgs.formats.json`, what is the difference with `builtins.toJSON`? Can I use it like in this module: https://github.com/NixOS/nixpkgs/blob/8284fc30c84ea47e63209d1a892aca1dfcd6bdf3/nixos/modules/services/logging/vector.nix#L20 ?
