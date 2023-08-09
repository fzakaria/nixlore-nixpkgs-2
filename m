From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: deprecate useHardenedMalloc
Date: Wed, 09 Aug 2023 19:50:32 +0000
Message-ID: <248040.rc1289123546@nixpkgs.nixlore.dev>
In-Reply-To: <248040.patch.4823d1bf38a9@nixpkgs.nixlore.dev>
References: <248040@nixpkgs.nixlore.dev> <248040.patch.4823d1bf38a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248040#discussion_r1289123546
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
> @@ -47,7 +47,7 @@
>  # Hardening
>  , graphene-hardened-malloc
>  # Whether to use graphene-hardened-malloc
> -, useHardenedMalloc ? true
> +, useHardenedMalloc ? false

If you change the default to `false`, you cannot distinguish between someone not setting the attribute and someone manually setting it to `false`. It might be better to use `null` as new default, warn if not `null`, and treat as `false` if it is `null`.

```suggestion
, useHardenedMalloc ? null
```
