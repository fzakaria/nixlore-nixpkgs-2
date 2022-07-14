From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: refactor
Date: Thu, 14 Jul 2022 17:41:51 +0000
Message-ID: <180889.rc921418785@nixpkgs.nixlore.dev>
In-Reply-To: <180889.rc919389736@nixpkgs.nixlore.dev>
References: <180889@nixpkgs.nixlore.dev> <180889.rc919389736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180889#discussion_r921418785
X-GitHub-Login: Mindavi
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

I think this is fine, I was mainly wondering if this was a more common pattern. I just looked at this pattern and it appears in quite some places already.

I do kinda like it to be honest :). Strange that we're not using this in more places, it does sorta make sense to do something like this.
