From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.jaxlib: refactor to support Nix-based builds
Date: Fri, 24 Dec 2021 06:16:29 +0000
Message-ID: <151909.rc774890270@nixpkgs.nixlore.dev>
In-Reply-To: <151909.patch.2222081b7537@nixpkgs.nixlore.dev>
References: <151909@nixpkgs.nixlore.dev> <151909.patch.2222081b7537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151909#discussion_r774890270
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -1,90 +1,280 @@
> [...]
> +      build:cuda --action_env TF_CUDA_COMPUTE_CAPABILITIES="${lib.concatStringsSep "," cudaCapabilities}"
> +    '' + ''
> +      CFG
> +    '';
> +
> +    # Copy-paste from TF derivation.
> +    # Most of these are not really used in jaxlib compilation but it's simpler to keep it
> +    # 'as is' so that it's more compatible with TF derivation.

I'd really prefer to trim this down to only the essentials. But I'm ok with merging it for now and then refactoring later.
