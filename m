From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.datadog_trace: 0.82.0 -> 0.89.0
Date: Sat, 08 Jul 2023 03:51:16 +0000
Message-ID: <242166.rc1256896509@nixpkgs.nixlore.dev>
In-Reply-To: <242166.patch.c8bb2d35d957@nixpkgs.nixlore.dev>
References: <242166@nixpkgs.nixlore.dev> <242166.patch.c8bb2d35d957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242166#discussion_r1256896509
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/datadog_trace/default.nix b/pkgs/development/php-packages/datadog_trace/default.nix
> @@ -1,22 +1,51 @@
> [...]
> +
> +  env.NIX_CFLAGS_COMPILE = "-O2";
> +
> +  nativeBuildInputs = [
> +    rustPlatform.bindgenHook
> +    rustPlatform.cargoSetupHook
> +    rustPlatform.rust.cargo
> +    rustPlatform.rust.rustc

`rustPlatform.rust.*` has been deprecated, this has been fixed in nix-init 0.2.4 / nixpkgs master

```suggestion
    cargo
    rustc
```

(and add them to the lambda parameters)
