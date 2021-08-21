From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpg123: Refactor, 1.26.5 -> 1.28.2
Date: Sat, 21 Aug 2021 08:44:16 +0000
Message-ID: <134349.rc693326518@nixpkgs.nixlore.dev>
In-Reply-To: <134349.rc693312722@nixpkgs.nixlore.dev>
References: <134349@nixpkgs.nixlore.dev> <134349.rc693312722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134349#discussion_r693326518
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mpg123/default.nix b/pkgs/applications/audio/mpg123/default.nix
> @@ -1,30 +1,50 @@
> [...]
>  
> -  nativeBuildInputs = lib.optionals withConplay [ makeWrapper ];
> +  nativeBuildInputs = lib.optionals withConplay [ makeWrapper ]
> +    ++ lib.optionals (withPulse || withJack) [ pkg-config ];
>  
>    buildInputs = lib.optionals withConplay [ perl ]
> -    ++ lib.optionals (!stdenv.isDarwin && !stdenv.targetPlatform.isWindows) [ alsa-lib ];
> +    ++ lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib ]

Added `withAlsa` and `withCoreAudio`.
