From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bookstack: Improve configuration handling and fix issues
Date: Tue, 11 Jan 2022 18:14:23 +0000
Message-ID: <154564.rc782412058@nixpkgs.nixlore.dev>
In-Reply-To: <154564.rc782232248@nixpkgs.nixlore.dev>
References: <154564@nixpkgs.nixlore.dev> <154564.rc782232248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154564#discussion_r782412058
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bookstack.nix b/nixos/modules/services/web-apps/bookstack.nix
> @@ -290,50 +357,47 @@ in {
> [...]
> +                else if false == v then "false"
> +                else if isSecret v then v._secret
> +                else throw "unsupported type ${typeOf v}: ${(lib.generators.toPretty {}) v}";
> +            };
> +          };
> +          secretPaths = lib.mapAttrsToList (_: v: v._secret) (lib.filterAttrs (_: isSecret) cfg.config);
> +          mkSecretReplacement = file: ''
> +            replace-secret '${file}' '${file}' "${cfg.dataDir}/.env"

While perhaps possible, it would be a bit messy - the main unit is defined by an instance of a submodule in the `phpfpm` module.
