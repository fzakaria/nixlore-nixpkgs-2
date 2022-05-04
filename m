From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Add mingwW64-llvm cross-system.
Date: Wed, 04 May 2022 10:39:18 +0000
Message-ID: <171418.rc864688813@nixpkgs.nixlore.dev>
In-Reply-To: <171418.rc864422734@nixpkgs.nixlore.dev>
References: <171418@nixpkgs.nixlore.dev> <171418.rc864422734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171418#discussion_r864688813
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/windows/mingw-w64/default.nix b/pkgs/os-specific/windows/mingw-w64/default.nix
> @@ -1,22 +1,34 @@
> [...]
> +    then [ "--disable-lib32" "--disable-lib64" "--enable-libarm32" ]
> +    else if stdenv.targetPlatform.isAarch64
> +    then [ "--disable-lib32" "--disable-lib64" "--enable-libarm64" ]
> +    else if stdenv.targetPlatform.isx86_32
> +    then [ "--enable-lib32" "--disable-lib64" ]
> +    else if stdenv.targetPlatform.isx86_64
> +    then [ "--disable-lib32" "--enable-lib64" ]
> +    else [];

Done.
