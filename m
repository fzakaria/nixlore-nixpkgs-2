From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetype: enable 64-bit API on 32-bit systems
Date: Wed, 13 Sep 2023 00:19:40 +0000
Message-ID: <254288.rc1323787654@nixpkgs.nixlore.dev>
In-Reply-To: <254288.patch.8bddf58c4aa5@nixpkgs.nixlore.dev>
References: <254288@nixpkgs.nixlore.dev> <254288.patch.8bddf58c4aa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254288#discussion_r1323787654
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/freetype/default.nix b/pkgs/development/libraries/freetype/default.nix
> @@ -55,7 +55,8 @@ stdenv.mkDerivation (finalAttrs: {
>    CC_BUILD = "${buildPackages.stdenv.cc}/bin/cc";
>  
>    # The asm for armel is written with the 'asm' keyword.
> -  CFLAGS = lib.optionalString stdenv.isAarch32 "-std=gnu99";
> +  CFLAGS = lib.optionalString stdenv.isAarch32 "-std=gnu99"
> +    + lib.optionalString stdenv.hostPlatform.is32bit " -D_FILE_OFFSET_BITS=64";

Would you mind leaving a comment about why this is needed?
Besides that, LGTM
