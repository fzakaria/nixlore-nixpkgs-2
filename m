From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rbdoom-3-bfg: init at 1.4.0
Date: Mon, 13 Mar 2023 00:04:30 +0000
Message-ID: <215937.rc1133347032@nixpkgs.nixlore.dev>
In-Reply-To: <215937.rc1133322306@nixpkgs.nixlore.dev>
References: <215937@nixpkgs.nixlore.dev> <215937.rc1133322306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215937#discussion_r1133347032
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/rbdoom-3-bfg/default.nix b/pkgs/games/rbdoom-3-bfg/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    vulkan-headers
> +  ];
> +
> +  configurePhase = ''
> +    mkdir build
> +    cd build
> +    cmake -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Release -DFFMPEG=OFF -DBINKDEC=ON ../neo
> +  '';

Oh yeah, and also see if you can enable `USE_SYSTEM_ZLIB` and stuff too, to avoid using their vendored versions
