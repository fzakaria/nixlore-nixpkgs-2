From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpg123: Refactor, 1.26.5 -> 1.28.2
Date: Sat, 21 Aug 2021 06:26:38 +0000
Message-ID: <134349.rc693312722@nixpkgs.nixlore.dev>
In-Reply-To: <134349.patch.beb286364694@nixpkgs.nixlore.dev>
References: <134349@nixpkgs.nixlore.dev> <134349.patch.beb286364694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134349#discussion_r693312722
X-GitHub-Login: jonringer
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

Personally, I would rather have a `withAlsa ? stdenv.hostPlatform.isLinux` at the top of the file for the inputs

but I guess I don't feel super strongly about this
