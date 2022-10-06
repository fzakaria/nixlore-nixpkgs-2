From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freefilesync: init at 11.25
Date: Thu, 06 Oct 2022 07:40:48 +0000
Message-ID: <192078.rc988657731@nixpkgs.nixlore.dev>
In-Reply-To: <192078.patch.60d578bfe72f@nixpkgs.nixlore.dev>
References: <192078@nixpkgs.nixlore.dev> <192078.patch.60d578bfe72f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192078#discussion_r988657731
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/freefilesync/default.nix b/pkgs/applications/networking/freefilesync/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +  ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    chmod +w FreeFileSync/Build
> +    cd FreeFileSync/Source
> +    make

Missing -j$NIX_BUILD_CORES

Also two lines below.
