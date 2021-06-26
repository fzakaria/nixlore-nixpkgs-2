From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nats: init
Date: Sat, 26 Jun 2021 17:42:46 +0000
Message-ID: <128189.rc659203574@nixpkgs.nixlore.dev>
In-Reply-To: <128189.patch.1002ce25a07e@nixpkgs.nixlore.dev>
References: <128189@nixpkgs.nixlore.dev> <128189.patch.1002ce25a07e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128189#discussion_r659203574
X-GitHub-Login: aanderse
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

Can the sysadmin enter anything in here that will cause `builtins.toJSON cfg.settings` to fail? Maybe it is just best to use `pkgs.formats.json` instead... :thinking:
