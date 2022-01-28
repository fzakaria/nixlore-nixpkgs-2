From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add headscale module
Date: Fri, 28 Jan 2022 21:54:46 +0000
Message-ID: <157046.rc794913558@nixpkgs.nixlore.dev>
In-Reply-To: <157046.patch.00db4205fbb2@nixpkgs.nixlore.dev>
References: <157046@nixpkgs.nixlore.dev> <157046.patch.00db4205fbb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157046#discussion_r794913558
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -0,0 +1,476 @@
> [...]
> +
> +    };
> +
> +  };
> +  config = mkIf cfg.enable {
> +
> +    services.headscale.extraSettings = {
> +      server_url = cfg.serverUrl;

all the leaf options defined here can conflict/merge with user-provided settings. it's best to treat everything in this set as defaults, eg by `mkDefault`ing every leaf attribute. another commonly used pattern would be to generate the config not from `cfg.extraSettings`, but from `recursiveUpdate (<this set>) cfg.extraSettings`. each has its pros and cons.
