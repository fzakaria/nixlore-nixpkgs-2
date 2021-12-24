From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.jaxlib: refactor to support Nix-based builds
Date: Fri, 24 Dec 2021 23:05:35 +0000
Message-ID: <151909.rc775087304@nixpkgs.nixlore.dev>
In-Reply-To: <151909.rc774890270@nixpkgs.nixlore.dev>
References: <151909@nixpkgs.nixlore.dev> <151909.rc774890270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151909#discussion_r775087304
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

ack ok I see... this is messier than I realized. i don't understand all the technical details exactly but I see where you're coming from. ideally we could come up with a cleaner way of handling `TF_SYSTEM_LIBS`, but that's def not in scope for this PR
