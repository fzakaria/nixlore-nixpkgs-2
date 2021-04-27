From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] punes: init at unstable-2021-04-25
Date: Tue, 27 Apr 2021 12:27:36 +0000
Message-ID: <120618.rc621158847@nixpkgs.nixlore.dev>
In-Reply-To: <120618.rc621144813@nixpkgs.nixlore.dev>
References: <120618@nixpkgs.nixlore.dev> <120618.rc621144813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120618#discussion_r621158847
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/punes/default.nix b/pkgs/misc/emulators/punes/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  buildInputs = [ ffmpeg qtbase qtsvg libGLU ]
> +    ++ lib.optionals stdenv.hostPlatform.isLinux [ alsaLib ]
> +    ++ lib.optionals stdenv.hostPlatform.isBSD [ sndio ];
> +
> +  dontUseCmakeConfigure = true;
> +
> +  enableParallelBuilding = true;
> +

It's not, build is single-threaded without this: https://github.com/NixOS/nixpkgs/pull/120618#issuecomment-826673124.
