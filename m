From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: support multiple platforms
Date: Thu, 07 Dec 2023 18:42:27 +0000
Message-ID: <256324.rc1419458641@nixpkgs.nixlore.dev>
In-Reply-To: <256324.rc1418050984@nixpkgs.nixlore.dev>
References: <256324@nixpkgs.nixlore.dev> <256324.rc1418050984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256324#discussion_r1419458641
X-GitHub-Login: ConnorBaker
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

Yes, we should update it.

Also yes, `env` is only those things which are representable as environment variables in bash. Per the error message I just got trying to make it a list of strings:

```
error: The ‘env’ attribute set can only contain derivation, string, boolean or integer attributes. The ‘autoPatchelfIgnoreMissingDeps’ attribute is of type list.
```
