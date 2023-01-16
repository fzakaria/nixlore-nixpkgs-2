From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Mon, 16 Jan 2023 22:04:08 +0000
Message-ID: <209870.rc1071601344@nixpkgs.nixlore.dev>
In-Reply-To: <209870.patch.7553d0fe2980@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.patch.7553d0fe2980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1071601344
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/default.nix b/pkgs/development/libraries/glibc/default.nix
> @@ -64,18 +67,46 @@ in
> [...]
> +    # Earlier versions of `glibc` did not require `libgcc_s.so`.  These two
> +    # functions are used very infrequently -- the most notable user is `libtcl`
> +    # via `expect`.
> +    #
> +    # Why does `glibc` need `libgcc_s.so` in order to do this?
> +    #
> +    # Thread cancellation can be either deferred (the default) or asynchronous.
> +    # Implementing asynchronous thread cancellation cooperation from the

```suggestion
    # Implementing asynchronous thread cancellation requires cooperation from the
```

I think
