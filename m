From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: preload jemalloc
Date: Thu, 27 May 2021 05:18:36 +0000
Message-ID: <124566.rc640293993@nixpkgs.nixlore.dev>
In-Reply-To: <124566.patch.01f8f4f074a8@nixpkgs.nixlore.dev>
References: <124566@nixpkgs.nixlore.dev> <124566.patch.01f8f4f074a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124566#discussion_r640293993
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
> @@ -720,7 +720,10 @@ in {
>            --keys-directory ${cfg.dataDir} \
>            --generate-keys
>        '';
> -      environment.PYTHONPATH = makeSearchPathOutput "lib" cfg.package.python.sitePackages [ pluginsEnv ];
> +      environment = {
> +        LD_PRELOAD = "${pkgs.jemalloc}/lib/libjemalloc.so";

This should have a flag to opt-in to this.
