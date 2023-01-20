From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ffmpeg: merge ffmpeg and ffmpeg-full
Date: Fri, 20 Jan 2023 20:14:33 +0000
Message-ID: <204198.rc1083006796@nixpkgs.nixlore.dev>
In-Reply-To: <204198@nixpkgs.nixlore.dev>
References: <204198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204198#discussion_r1083006796
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/unbound/default.nix b/pkgs/tools/networking/unbound/default.nix
> @@ -110,7 +110,7 @@ stdenv.mkDerivation rec {
>  
>    checkInputs = [ bison ];
>  
> -  doCheck = true;
> +  doCheck = stdenv.hostPlatform == stdenv.buildPlatform;

why is this cross commit in this PR?

these changes also aren't necessary https://github.com/NixOS/nixpkgs/blob/c4961615c7b65e4186076ae3bf521eb40ad48f91/pkgs/stdenv/generic/make-derivation.nix#L168
