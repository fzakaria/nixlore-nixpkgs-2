From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] flake: fix `lib.trivial.version` when used from a flake
Date: Mon, 30 Oct 2023 17:28:45 +0000
Message-ID: <257100.rc1376581837@nixpkgs.nixlore.dev>
In-Reply-To: <257100.patch.ede5720a0dde@nixpkgs.nixlore.dev>
References: <257100@nixpkgs.nixlore.dev> <257100.patch.ede5720a0dde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257100#discussion_r1376581837
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/flake.nix b/lib/flake.nix
> @@ -1,5 +1,10 @@
> [...]
>    description = "Library of low-level helper functions for nix expressions.";
>  
> -  outputs = { self }: { lib = import ./.; };
> +  outputs = { self }:
> +    let
> +      lib' = import ./.;
> +    in {
> +      lib = lib'.extend (import ./__flake-version-info.nix self);

`'` is often used for the second state rather than the first, particularly in math.

```suggestion
      lib0 = import ./.;
    in {
      lib = lib0.extend (import ./__flake-version-info.nix self);
```

```suggestion
      libBase = import ./.;
    in {
      lib = libBase.extend (import ./__flake-version-info.nix self);
```
