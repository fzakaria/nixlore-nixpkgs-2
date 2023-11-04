From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: fix cross compilation to x86_64
Date: Sat, 04 Nov 2023 22:12:03 +0000
Message-ID: <233628.rc1382472690@nixpkgs.nixlore.dev>
In-Reply-To: <233628.patch.9bc04e4eeb71@nixpkgs.nixlore.dev>
References: <233628@nixpkgs.nixlore.dev> <233628.patch.9bc04e4eeb71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233628#discussion_r1382472690
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -159,9 +163,101 @@ rec {
> [...]
> +        cargoEnvVarTarget =
> +          lib.strings.replaceStrings ["-"] ["_"]
> +            (lib.strings.toUpper final.rust.cargoShortTarget);
> +
> +        # True if the target is no_std
> +        # https://github.com/rust-lang/rust/blob/2e44c17c12cec45b6a682b1e53a04ac5b5fcc9d2/src/bootstrap/config.rs#L415-L421
> +        isNoStdTarget =
> +          builtins.any (t: lib.hasInfix t final.rust.rustcTarget) ["-none" "nvptx" "switch" "-uefi"];

I'd really like to not use string-pattern-matching for this...

```suggestion
          final.isNone;
```

`isUefi` is added by https://github.com/NixOS/nixpkgs/pull/231951 so once that merges we can append a `|| final.isUefi` here.

What is `switch`?

Anybody targeting `nvptx` is going to have to construct their own platform object anyways; they can just set `isNoStdTarget`.
