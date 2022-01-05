From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Networkd containers
Date: Wed, 05 Jan 2022 17:56:22 +0000
Message-ID: <140669.rc779024335@nixpkgs.nixlore.dev>
In-Reply-To: <140669.patch.d09cddd6d02c@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev> <140669.patch.d09cddd6d02c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669#discussion_r779024335
X-GitHub-Login: mohe2015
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

I assume this is too complicated to implement?
