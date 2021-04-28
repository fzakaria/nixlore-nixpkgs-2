From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] better lxd support
Date: Wed, 28 Apr 2021 06:02:18 +0000
Message-ID: <120965.rc621838996@nixpkgs.nixlore.dev>
In-Reply-To: <120965.patch.1c31f8db6ae8@nixpkgs.nixlore.dev>
References: <120965@nixpkgs.nixlore.dev> <120965.patch.1c31f8db6ae8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120965#discussion_r621838996
X-GitHub-Login: andir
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

Why does it have to be YAML? if the tool is fine with JSON we can skip the local build and the requirement of having remarshal locally. I find it annoying very frequently with other modules.
