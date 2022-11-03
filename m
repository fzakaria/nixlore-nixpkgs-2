From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] b2sum: fix build on aarch64 platforms
Date: Thu, 03 Nov 2022 09:51:30 +0000
Message-ID: <199261.rc1012688379@nixpkgs.nixlore.dev>
In-Reply-To: <199261.patch.16943480e2a1@nixpkgs.nixlore.dev>
References: <199261@nixpkgs.nixlore.dev> <199261.patch.16943480e2a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199261#discussion_r1012688379
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/b2sum/default.nix b/pkgs/tools/security/b2sum/default.nix
> @@ -13,6 +13,12 @@ stdenv.mkDerivation {
>      sha256 = "E60M9oP/Sdfg/L3ZxUcDtUXhFz9oP72IybdtVUJh9Sk=";
>    };
>  
> +  postPatch = lib.optionalString (!stdenv.hostPlatform.isx86) ''
> +    substituteInPlace makefile \
> +      --replace "#FILES=b2sum.c ../ref/" "FILES=b2sum.c ../ref/" \
> +      --replace "FILES=b2sum.c ../sse/" "#FILES=b2sum.c ../sse/"

```suggestion
    # Use the generic C implementation rather than the SSE optimised version on non-x86 platforms
    substituteInPlace makefile \
      --replace "#FILES=b2sum.c ../ref/" "FILES=b2sum.c ../ref/" \
      --replace "FILES=b2sum.c ../sse/" "#FILES=b2sum.c ../sse/"
```
