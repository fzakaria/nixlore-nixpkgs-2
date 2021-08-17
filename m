From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpg123: Refactor, 1.26.5 -> 1.28.2
Date: Tue, 17 Aug 2021 20:44:20 +0000
Message-ID: <134349.rc690708971@nixpkgs.nixlore.dev>
In-Reply-To: <134349.patch.beb286364694@nixpkgs.nixlore.dev>
References: <134349@nixpkgs.nixlore.dev> <134349.patch.beb286364694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134349#discussion_r690708971
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mpg123/default.nix b/pkgs/applications/audio/mpg123/default.nix
> @@ -1,31 +1,53 @@
> [...]
> +    ++ lib.optionals (withPulse || withJack) [ pkg-config ];
>  
>    buildInputs = lib.optionals withConplay [ perl ]
> -    ++ lib.optionals (!stdenv.isDarwin && !stdenv.targetPlatform.isWindows) [ alsa-lib ];
> +    ++ lib.optionals (stdenv.hostPlatform.isLinux) [ alsa-lib ]
> +    ++ lib.optionals withPulse [ libpulseaudio ]
> +    ++ lib.optionals (stdenv.hostPlatform.isDarwin) [ AudioUnit AudioToolbox ]
> +    ++ lib.optionals withJack [ jack ];

```suggestion
    ++ lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib ]
    ++ lib.optionals withPulse [ libpulseaudio ]
    ++ lib.optionals stdenv.hostPlatform.isDarwin [ AudioUnit AudioToolbox ]
    ++ lib.optionals withJack [ jack ];

```
