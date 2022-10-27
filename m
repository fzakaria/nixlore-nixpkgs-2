From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add opensearch package and module
Date: Thu, 27 Oct 2022 22:00:21 +0000
Message-ID: <197800.rc1007416710@nixpkgs.nixlore.dev>
In-Reply-To: <197800.patch.1c8d7fcedc71@nixpkgs.nixlore.dev>
References: <197800@nixpkgs.nixlore.dev> <197800.patch.1c8d7fcedc71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197800#discussion_r1007416710
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/opensearch.nix b/nixos/modules/services/search/opensearch.nix
> @@ -0,0 +1,221 @@
> [...]
> +
> +    single_node = mkOption {
> +      description = lib.mdDoc "Start a single-node cluster";
> +      default = true;
> +      type = types.bool;
> +    };
> +
> +    extraConf = mkOption {

Maybe just replace this with a `settings` option? `freeform` options? See https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md for details.
