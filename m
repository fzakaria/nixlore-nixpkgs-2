From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: Inline static overlay
Date: Mon, 11 Jan 2021 13:47:21 +0000
Message-ID: <108450.rc555057132@nixpkgs.nixlore.dev>
In-Reply-To: <108450.rc551729504@nixpkgs.nixlore.dev>
References: <108450@nixpkgs.nixlore.dev> <108450.rc551729504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108450#discussion_r555057132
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

@cdepillabout I thought a bit about out; since this is always what `isStatic` is for I think it would be better to add more documention where it is defined instead, rather than at every use site.
