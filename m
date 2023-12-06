From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: support multiple platforms
Date: Wed, 06 Dec 2023 22:29:24 +0000
Message-ID: <256324.rc1418050984@nixpkgs.nixlore.dev>
In-Reply-To: <256324.patch.6179d88b7d98@nixpkgs.nixlore.dev>
References: <256324@nixpkgs.nixlore.dev> <256324.patch.6179d88b7d98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256324#discussion_r1418050984
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/generic-builders/manifest.nix b/pkgs/development/cuda-modules/generic-builders/manifest.nix
> @@ -0,0 +1,249 @@
> [...]
> +      '';
> +
> +    # libcuda needs to be resolved during runtime
> +    # NOTE: Due to the use of __structuredAttrs, we can't use a list for autoPatchelfIgnoreMissingDeps, since it
> +    # will take only the first value. Instead, we produce a string with the values separated by spaces.
> +    # Using the `env` attribute ensures that the value is representable as one of the primitives allowed by
> +    # bash's environment variables.
> +    env.autoPatchelfIgnoreMissingDeps = "libcuda.so libcuda.so.*";

The json should contain the whole array, we should update `autoPatchelfHook` to work with structuredAttrs correctly. Also regarding the comment on `env`: AFAIU `env` is treated specially by mkDerivation and it's strings-only. Is it?
