From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audacity: 3.0.2 -> 3.1.3
Date: Tue, 05 Apr 2022 15:57:34 +0000
Message-ID: <152273.rc842977290@nixpkgs.nixlore.dev>
In-Reply-To: <152273.rc842575995@nixpkgs.nixlore.dev>
References: <152273@nixpkgs.nixlore.dev> <152273.rc842575995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152273#discussion_r842977290
X-GitHub-Login: infinisil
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

There's no setting to not generate that. The script comes from [here](https://github.com/audacity/audacity/blob/master/linux/audacity.sh), it's pretty simple, we just create our own version with the ffmpeg dependency added.
