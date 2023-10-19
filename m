From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Thu, 19 Oct 2023 08:45:29 +0000
Message-ID: <256230.rc1365140163@nixpkgs.nixlore.dev>
In-Reply-To: <256230.rc1362655178@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev> <256230.rc1362655178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#discussion_r1365140163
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

Thanks @Kiskae! Rewrote the bit in the last commit
