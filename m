From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/90] Add `haskell.lib.incremental` utility
Date: Mon, 28 Nov 2022 23:27:54 +0000
Message-ID: <203499.rc1034152846@nixpkgs.nixlore.dev>
In-Reply-To: <203499.patch.9b79c9d5fa63@nixpkgs.nixlore.dev>
References: <203499@nixpkgs.nixlore.dev> <203499.patch.9b79c9d5fa63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203499#discussion_r1034152846
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/lib/default.nix b/pkgs/development/haskell-modules/lib/default.nix
> @@ -354,4 +354,6 @@ rec {
>    # same package in the (recursive) dependencies of the package being
>    # built. Will delay failures, if any, to compile time.
>    allowInconsistentDependencies = compose.allowInconsistentDependencies;
> +
> +  incremental = pkgs: args: compose.incremental args pkgs;

Very small nitpick, but `pkgs` is currently only a single package, right?

```suggestion
  incremental = pkg: args: compose.incremental args pkg;
```
