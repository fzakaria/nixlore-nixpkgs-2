From: "gridbugs" <gridbugs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init bsnes hd
Date: Fri, 23 Jul 2021 12:11:48 +0000
Message-ID: <130166.rc675517380@nixpkgs.nixlore.dev>
In-Reply-To: <130166.rc674719757@nixpkgs.nixlore.dev>
References: <130166@nixpkgs.nixlore.dev> <130166.rc674719757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130166#discussion_r675517380
X-GitHub-Login: gridbugs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/bsnes-hd/default.nix b/pkgs/misc/emulators/bsnes-hd/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +                                alsa-lib openal libpulseaudio ]
> +  ++ optionals stdenv.isDarwin [ Cocoa OpenAL ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    make -j$NIX_BUILD_CORES -C bsnes prefix=$out
> +    runHook postBuild
> +  '';

Fixed and squashed
