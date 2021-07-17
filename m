From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixUnstable: 2.4pre20210601_5985b8b -> 2.4pre20210707_02dd6bb
Date: Sat, 17 Jul 2021 21:52:07 +0000
Message-ID: <129574.rc671747793@nixpkgs.nixlore.dev>
In-Reply-To: <129574.rc671743082@nixpkgs.nixlore.dev>
References: <129574@nixpkgs.nixlore.dev> <129574.rc671743082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129574#discussion_r671747793
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14591,6 +14591,18 @@ in
> [...]
> +    patches = (drv.patches or []) ++ [
> +      # Part of the GC solution in https://github.com/NixOS/nix/pull/4944
> +      (pkgs.fetchpatch {
> +        url = https://github.com/hercules-ci/nix/raw/5c58d84a76d96f269e3ff1e72c9c9ba5f68576af/boehmgc-coroutine-sp-fallback.diff;
> +        sha256 = "sha256-JvnWVTlkltmQUs/0qApv/LPZ690UX1/2hEP+LYRwKbI=";
> +      })
> +    ];
> +  });

I maintain Haskell bindings for Nix and exposing it is useful to me. I guess I could expose it via passthru instead.
