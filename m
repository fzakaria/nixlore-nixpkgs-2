From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Wed, 18 Oct 2023 00:13:58 +0000
Message-ID: <256230.rc1362948479@nixpkgs.nixlore.dev>
In-Reply-To: <256230.rc1362655178@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev> <256230.rc1362655178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#discussion_r1362948479
X-GitHub-Login: SomeoneSerge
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

What I meant is, I thought structuredAttrs would prevent requiredSystemFeatures the list from collapsing into a string. But I didn't check if the list really goes into the env.*
