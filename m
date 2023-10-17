From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Tue, 17 Oct 2023 21:33:18 +0000
Message-ID: <256230.rc1362816197@nixpkgs.nixlore.dev>
In-Reply-To: <256230.rc1362655178@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev> <256230.rc1362655178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#discussion_r1362816197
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

Are `env.*` values always going to be a string? Whatever happens when one uses structured attrs?
