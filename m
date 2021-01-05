From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: Inline static overlay
Date: Tue, 05 Jan 2021 05:48:11 +0000
Message-ID: <108450.rc551729020@nixpkgs.nixlore.dev>
In-Reply-To: <108450.patch.a52f9a18bf28@nixpkgs.nixlore.dev>
References: <108450@nixpkgs.nixlore.dev> <108450.patch.a52f9a18bf28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108450#discussion_r551729020
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -33,9 +33,9 @@ in
>  , profilingDetail ? "exported-functions"
>  # TODO enable shared libs for cross-compiling
>  , enableSharedExecutables ? false
> -, enableSharedLibraries ? (ghc.enableShared or false)
> +, enableSharedLibraries ? !stdenv.hostPlatform.isStatic && (ghc.enableShared or false)
>  , enableDeadCodeElimination ? (!stdenv.isDarwin)  # TODO: use -dead_strip for darwin
> -, enableStaticLibraries ? !(stdenv.hostPlatform.isWindows or stdenv.hostPlatform.isWasm)

Is this change necessary?  I think [`!(a or b) == !a and !b`](https://en.wikipedia.org/wiki/De_Morgan%27s_laws).

Although it would be really nice to have a comment above this line explaining why static libraries are disabled when the host platform is windows or wasm.
