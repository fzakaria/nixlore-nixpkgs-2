From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 1.33.3 -> 1.34.0
Date: Fri, 26 May 2023 09:22:45 +0000
Message-ID: <233989.rc1206485308@nixpkgs.nixlore.dev>
In-Reply-To: <233989.rc1206476960@nixpkgs.nixlore.dev>
References: <233989@nixpkgs.nixlore.dev> <233989.rc1206476960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233989#discussion_r1206485308
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/deno/default.nix b/pkgs/development/web/deno/default.nix
> @@ -12,26 +13,27 @@
> [...]
>    buildInputs = lib.optionals stdenv.isDarwin (
>      [ libiconv darwin.libobjc ] ++
> -    (with darwin.apple_sdk.frameworks; [ Security CoreServices Metal Foundation QuartzCore ])
> +    (
> +      with darwin.apple_sdk.frameworks;
> +      [ Security CoreServices Metal Foundation QuartzCore ] ++
> +      # for lld
> +      lib.optionals (stdenv.isAarch64) [ CoreFoundation ]

You built it on aarch64-darwin? ofborg hasn't started yet
