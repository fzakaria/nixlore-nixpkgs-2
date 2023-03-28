From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: misc CUDA-related updates and fixes; add enableLto
Date: Tue, 28 Mar 2023 00:00:32 +0000
Message-ID: <221370.rc1149895438@nixpkgs.nixlore.dev>
In-Reply-To: <221370.patch.cd16931110f1@nixpkgs.nixlore.dev>
References: <221370@nixpkgs.nixlore.dev> <221370.patch.cd16931110f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221370#discussion_r1149895438
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
> @@ -338,12 +368,30 @@ stdenv.mkDerivation {
> [...]
> +    # LTO options
> +    (opencvFlag "ENABLE_LTO" enableLto)
> +    (opencvFlag "ENABLE_THIN_LTO" (
> +      enableLto && (
> +        # Only clang supports thin LTO, so we must either be using clang through the stdenv,
> +        stdenv.cc.isClang ||
> +          # or through the backend stdenv.
> +          (enableCuda && backendStdenv.cc.isClang)

I guess we currently can't test this as we hard-wire cuda to gcc. H'm
