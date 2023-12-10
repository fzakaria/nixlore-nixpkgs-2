From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] flake: fix `lib.trivial.version` when used from a flake
Date: Sun, 10 Dec 2023 04:45:27 +0000
Message-ID: <257100.rc1421683534@nixpkgs.nixlore.dev>
In-Reply-To: <257100.rc1421683477@nixpkgs.nixlore.dev>
References: <257100@nixpkgs.nixlore.dev> <257100.rc1421683477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257100#discussion_r1421683534
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -446,7 +446,7 @@ rec {
>       annotated with function args.
>    */
>    isFunction = f: builtins.isFunction f ||
> -    (f ? __functor && isFunction (f.__functor f));
> +    (f ? __functor && lib.trivial.isFunction (f.__functor f));

Please do the same for the rest - at least for everything that doesn't perform I/O like `warn`.
