From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: refactor
Date: Fri, 15 Jul 2022 14:04:32 +0000
Message-ID: <180889.rc922199180@nixpkgs.nixlore.dev>
In-Reply-To: <180889.rc919389736@nixpkgs.nixlore.dev>
References: <180889@nixpkgs.nixlore.dev> <180889.rc919389736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180889#discussion_r922199180
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boehm-gc/default.nix b/pkgs/development/libraries/boehm-gc/default.nix
> @@ -1,19 +1,24 @@
> [...]
> +{ config
> +, lib
> +, stdenv
> +, fetchurl
>  , autoreconfHook
> -, enableLargeConfig ? false # doc: https://github.com/ivmai/bdwgc/blob/v8.0.6/doc/README.macros (LARGE_CONFIG)
> +# doc: https://github.com/ivmai/bdwgc/blob/v8.0.6/doc/README.macros (LARGE_CONFIG)
> +, enableLargeConfig ? config.boehmgc.enableLargeConfig or false

I don't see the need to add yet another undocumented config entry. Please remove it.

> Strange that we're not using this in more places

Because currently it has no structure and is fully undocumented like the inputs flags.
