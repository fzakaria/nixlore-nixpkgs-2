From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signalbackup-tools: 20220711 -> 20220810
Date: Thu, 11 Aug 2022 02:28:19 +0000
Message-ID: <185963.rc943052358@nixpkgs.nixlore.dev>
In-Reply-To: <185963.patch.9077d5e321ca@nixpkgs.nixlore.dev>
References: <185963@nixpkgs.nixlore.dev> <185963.patch.9077d5e321ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185963#discussion_r943052358
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signalbackup-tools/default.nix b/pkgs/applications/networking/instant-messengers/signalbackup-tools/default.nix
> @@ -1,30 +1,31 @@
> [...]
> +      sha256 = "sha256-i7fuPBil8zB+V3wHHdcbmP79OZoTfG2ZpXPQ3m7X06c=";
> +    })
>    ];
> -  buildPhase = ''
> -    $CXX $buildFlags */*.cc *.cc -lcrypto -lsqlite3 -o signalbackup-tools
> +
> +  buildInputs = [ openssl sqlite ];
> +  buildPhase = lib.optionalString stdenv.isDarwin ''

Please `runHook preBuild` and `runHook postBuild` here. You should also fix your `installPhase` to do the same.
