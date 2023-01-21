From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils: 2.39 -> 2.40
Date: Sat, 21 Jan 2023 11:49:15 +0000
Message-ID: <211126.rc1083280699@nixpkgs.nixlore.dev>
In-Reply-To: <211126.patch.e1ef521cffc2@nixpkgs.nixlore.dev>
References: <211126@nixpkgs.nixlore.dev> <211126.patch.e1ef521cffc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211126#discussion_r1083280699
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
> @@ -106,7 +104,15 @@ stdenv.mkDerivation {
> [...]
> +  # Ideally we would like to always install 'lib' into a separate
> +  # target. Unfortunately cross-compiled binutils installs libraries
> +  # across both `$lib/lib/` and `$out/$target/lib` with a reference
> +  # from $out to $lib. Probably a binutils bug: all libraries should go
> +  # to $lib as binutils does not build target libraries. Let's make our
> +  # life slightly simpler by installing everything into $out for
> +  # cross-binutils.
> +  ++ lib.optionals (targetPlatform == hostPlatform) [ "lib" ];

```suggestion
  ;
```

Can we keep the layout the same between native and cross?

The big promise of CA-derivations is being able to swap them (for example if you have a slow embedded platform you can cross-build most of its packages, and native-build only the ones that don't support cross-compilation).  But they need to have the same outputs for that to work.

But if we need a separate `lib` output on native then we should keep it.
