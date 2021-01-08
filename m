From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: Inline static overlay
Date: Fri, 08 Jan 2021 15:06:32 +0000
Message-ID: <108450.rc553997188@nixpkgs.nixlore.dev>
In-Reply-To: <108450.rc551729020@nixpkgs.nixlore.dev>
References: <108450@nixpkgs.nixlore.dev> <108450.rc551729020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108450#discussion_r553997188
X-GitHub-Login: Ericson2314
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

Yes I thought i was going to change it more but then I didn't. I'll put back.
