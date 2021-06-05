From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] better lxd support
Date: Sat, 05 Jun 2021 00:38:17 +0000
Message-ID: <120965.rc645915665@nixpkgs.nixlore.dev>
In-Reply-To: <120965.rc621838996@nixpkgs.nixlore.dev>
References: <120965@nixpkgs.nixlore.dev> <120965.rc621838996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120965#discussion_r645915665
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/lxc-container.nix b/nixos/modules/virtualisation/lxc-container.nix
> @@ -1,26 +1,137 @@
> [...]
> +        description = "Additional properties";
> +        type = types.attrs;
> +        default = {};
> +      };
> +    };
> +  };
> +
> +  toYAML = name: attrs: pkgs.runCommandNoCC name {

This is based on the assumption the same code can parse both JSON and YAML, which is not the case.
