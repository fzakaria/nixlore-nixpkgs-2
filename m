From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Networkd containers
Date: Thu, 16 Feb 2023 21:06:15 +0000
Message-ID: <140669.rc1109023098@nixpkgs.nixlore.dev>
In-Reply-To: <140669.rc779024335@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev> <140669.rc779024335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669#discussion_r1109023098
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers-next/default.nix b/nixos/modules/virtualisation/containers-next/default.nix
> @@ -0,0 +1,570 @@
> [...]
> +    };
> +  };
> +
> +  config = mkIf (cfg != {}) {
> +    assertions = [
> +      { assertion = !config.boot.isContainer;
> +        description = ''
> +          Cannot start containers inside a container!

This is absolutely not tested and unexplored, so I think we should keep this as safeguard %)
