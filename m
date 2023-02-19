From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Replace lisp-modules with implementation based on github:uthar/nix-cl
Date: Sun, 19 Feb 2023 14:43:59 +0000
Message-ID: <216051.rc1111250876@nixpkgs.nixlore.dev>
In-Reply-To: <216051.patch.005a65ded9f1@nixpkgs.nixlore.dev>
References: <216051@nixpkgs.nixlore.dev> <216051.patch.005a65ded9f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216051#discussion_r1111250876
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/default.nix b/pkgs/development/lisp-modules/default.nix
> @@ -0,0 +1,299 @@
> [...]
> +        source ${./setup-hook.sh}
> +        buildAsdfPath
> +      '';
> +
> +      buildPhase = optionalString (src != null) ''
> +        export CL_SOURCE_REGISTRY=$CL_SOURCE_REGISTRY:$src//
> +        export ASDF_OUTPUT_TRANSLATIONS="$src:$(pwd):${storeDir}:${storeDir}"
> +        ${pkg}/bin/${program} ${flags} < $buildScript

This does not look cross friendly
