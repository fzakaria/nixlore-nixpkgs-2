From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Thu, 06 Jul 2023 17:23:26 +0000
Message-ID: <241741.rc1254725367@nixpkgs.nixlore.dev>
In-Reply-To: <241741.patch.c10ea61e0ead@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev> <241741.patch.c10ea61e0ead@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#discussion_r1254725367
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/zig/build-zig-package/default.nix b/pkgs/build-support/zig/build-zig-package/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +{ strictDeps ? true
> +, nativeBuildInputs ? [ ]
> +, enableParallelBuilding ? true
> +, meta ? { }
> +, ...
> +}@attrs:
> +
> +stdenv.mkDerivation (attrs // {

**Don't apply**

```suggestion
stdenv.mkDerivation (finalAttrs: attrs // {
```

Ok, so I would have suggested this, and then reference `finalAttrs.zigBuildFlags` and such down below, but by going through the builder environment, you achieve the same effect.

If you do ever need to have a bit of Nix-level logic that involves a derivation attribute, you could make use of `finalAttrs` and get the final value from there, all at the Nix language level.

```nix
zig build -Drelease-safe -Dcpu=baseline ${frobnicate finalAttrs.zigBuildFlags}
```

Something like that.
