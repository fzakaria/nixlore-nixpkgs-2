From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp: 0.17.1 -> 1.0.0
Date: Sun, 09 Aug 2020 09:22:16 +0000
Message-ID: <94849.rc467559313@nixpkgs.nixlore.dev>
In-Reply-To: <94849.rc467134178@nixpkgs.nixlore.dev>
References: <94849@nixpkgs.nixlore.dev> <94849.rc467134178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94849#discussion_r467559313
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -32,28 +48,28 @@ in stdenv.mkDerivation rec {
> [...]
> -    ./jemalloc-disable-shared.patch
>    ];
> 
> +  # Properly exported static targets. Remove at the next version bump.
> +  postPatch = ''
> +    pushd ..
> +    patch -p1 < ${static-utf8proc-patch}
> +    patch -p1 < ${static-targets-patch}

Had to make one more adjustment, both `pkgsStatic.arrow-cpp` and `python38Packages.pyarrow` worked for my testcases.
