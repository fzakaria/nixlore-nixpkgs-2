From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Draft: ghc: Make GHC more robust on AArch64/Darwin
Date: Wed, 15 Sep 2021 23:01:21 +0000
Message-ID: <138070.rc709633898@nixpkgs.nixlore.dev>
In-Reply-To: <138070.patch.70257a979dd6@nixpkgs.nixlore.dev>
References: <138070@nixpkgs.nixlore.dev> <138070.patch.70257a979dd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138070#discussion_r709633898
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.7.nix b/pkgs/development/compilers/ghc/8.10.7.nix
> @@ -231,6 +234,9 @@ stdenv.mkDerivation (rec {
>    ] ++ lib.optionals (targetPlatform == hostPlatform && hostPlatform.libc != "glibc" && !targetPlatform.isWindows) [
>      "--with-iconv-includes=${libiconv}/include"
>      "--with-iconv-libraries=${libiconv}/lib"
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    "CFLAGS=--target=${stdenv.hostPlatform.config}"

I think the nixpkgs cc wrapper always passes `-target` and it should have no effect passing it a second time actually:

<https://github.com/NixOS/nixpkgs/blob/2eb8695646429ed33c060c868bf4be5f464257d2/pkgs/build-support/cc-wrapper/default.nix#L301>

AFAIK we don't bypass the cc-wrapper for GHC anywhere.
