From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: refactor
Date: Tue, 12 Jul 2022 20:16:18 +0000
Message-ID: <180889.rc919389736@nixpkgs.nixlore.dev>
In-Reply-To: <180889.patch.643c72495e46@nixpkgs.nixlore.dev>
References: <180889@nixpkgs.nixlore.dev> <180889.patch.643c72495e46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180889#discussion_r919389736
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

In general looks ok to me, but I'm not sure about the addition of the `config` object. Why is it added as an extra on top of the boolean arguments?
