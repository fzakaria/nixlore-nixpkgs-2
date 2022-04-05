From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audacity: 3.0.2 -> 3.1.3
Date: Tue, 05 Apr 2022 16:20:48 +0000
Message-ID: <152273.rc843009338@nixpkgs.nixlore.dev>
In-Reply-To: <152273.rc842575995@nixpkgs.nixlore.dev>
References: <152273@nixpkgs.nixlore.dev> <152273.rc842575995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152273#discussion_r843009338
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/audacity/default.nix b/pkgs/applications/audio/audacity/default.nix
> @@ -166,16 +169,31 @@ stdenv.mkDerivation rec {
> [...]
>  
>    doCheck = false; # Test fails
>  
> +  # Replace audacity's wrapper, to:
> +  # - put it in the right place, it shouldn't be in "$out/audacity"
> +  # - Add the ffmpeg dynamic dependency
> +  postInstall = lib.optionalString stdenv.isLinux ''
> +    rm "$out/audacity"

I see.

I guess we could patch this out here https://github.com/audacity/audacity/blob/dc2bdfe1a5695c161644001b06c565dd465d6ce6/src/CMakeLists.txt#L1511-L1513
but `rm` looks fine

Maybe `Replace audacity's wrapper, to:` -> `Replace audacity's existing wrapper, to:`
