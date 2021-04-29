From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] better lxd support
Date: Thu, 29 Apr 2021 16:28:16 +0000
Message-ID: <120965.rc623210140@nixpkgs.nixlore.dev>
In-Reply-To: <120965.rc621838996@nixpkgs.nixlore.dev>
References: <120965@nixpkgs.nixlore.dev> <120965.rc621838996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120965#discussion_r623210140
X-GitHub-Login: flokli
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

YAML is a superset of JSON, so if they support parsing yaml, giving json should be fine.
