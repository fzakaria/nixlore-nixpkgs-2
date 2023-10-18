From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Wed, 18 Oct 2023 14:53:43 +0000
Message-ID: <256230.rc1364028360@nixpkgs.nixlore.dev>
In-Reply-To: <256230.rc1362655178@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev> <256230.rc1362655178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#discussion_r1364028360
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/main.py b/pkgs/by-name/ni/nix-required-mounts/main.py
> @@ -0,0 +1,121 @@
> [...]
> +            pattern["onFeatures"] for pattern in allowed_patterns.values()
> +        )
> +    )
> +
> +    drv_env = drv[canon_drv_path].get("env", {})
> +    features = drv_env.get("requiredSystemFeatures", [])
> +    if isinstance(features, str):
> +        features = features.split()

Maybe refer to the code that nix uses to resolve it?

https://github.com/NixOS/nix/blob/201c115c3e242e3db60a2cd1583223d4e196d6e5/src/libstore/parsed-derivations.cc#L64-L99

If `structuredAttrs`, then it is a array of strings in the "__json" json serialization.
Else it is a whitespace-separated string in the environment.
