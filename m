From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opensearch: init at 2.5.0
Date: Tue, 14 Feb 2023 15:11:27 +0000
Message-ID: <175000.rc1105956275@nixpkgs.nixlore.dev>
In-Reply-To: <175000.rc1100610790@nixpkgs.nixlore.dev>
References: <175000@nixpkgs.nixlore.dev> <175000.rc1100610790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175000#discussion_r1105956275
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/opensearch.nix b/nixos/modules/services/search/opensearch.nix
> @@ -0,0 +1,221 @@
> [...]
> +          fi
> +        ''}
> +
> +        mkdir -m 0700 -p ${cfg.dataDir}
> +
> +        # Install plugins
> +        ln -sfT ${cfg.package}/lib ${cfg.dataDir}/lib
> +        ln -sfT ${cfg.package}/modules ${cfg.dataDir}/modules

tmpfiles should not be used for this! It's much better to do it as it's already done, as that makes sure the symlinks are set up when the service starts. Doing the same thing with tmpfiles can result in the service being run before the symlinks are created.
