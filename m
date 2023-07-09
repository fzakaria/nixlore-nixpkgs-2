From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.datadog_trace: 0.82.0 -> 0.89.0
Date: Sun, 09 Jul 2023 23:58:35 +0000
Message-ID: <242166.rc1257571694@nixpkgs.nixlore.dev>
In-Reply-To: <242166.patch.c8bb2d35d957@nixpkgs.nixlore.dev>
References: <242166@nixpkgs.nixlore.dev> <242166.patch.c8bb2d35d957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242166#discussion_r1257571694
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/datadog_trace/default.nix b/pkgs/development/php-packages/datadog_trace/default.nix
> @@ -1,22 +1,56 @@
> [...]
> +, darwin
> +}@attrs:
>  
> -buildPecl rec {
> -  pname = "ddtrace";
> -  version = "0.82.0";
> +php.buildPecl rec {
> +  stdenv = if attrs.stdenv.isDarwin then darwin.apple_sdk_11_0.stdenv else attrs.stdenv;

That is not necessary. darwin.apple_sdk_11_0.stdenv is stdenv for linux.
