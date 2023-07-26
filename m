From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/image: systemd-repart based GPT image builder
Date: Wed, 26 Jul 2023 22:07:42 +0000
Message-ID: <245250.rc1275526871@nixpkgs.nixlore.dev>
In-Reply-To: <245250.rc1274805161@nixpkgs.nixlore.dev>
References: <245250@nixpkgs.nixlore.dev> <245250.rc1274805161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245250#discussion_r1275526871
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/gpt.nix b/nixos/modules/image/gpt.nix
> @@ -0,0 +1,202 @@
> [...]
> +        makeClosure = paths: pkgs.closureInfo { rootPaths = paths; };
> +
> +        # Add the closure of the provided Nix store paths to cfg.partitions so
> +        # that amend-repart-definitions.py can read it.
> +        addClosure = _name: partitionConfig: partitionConfig // (
> +          lib.optionalAttrs
> +            (partitionConfig.storePaths or [ ] != [ ])
> +            { closure = "${makeClosure partitionConfig.storePaths}/store-paths"; }

See my other comments.
