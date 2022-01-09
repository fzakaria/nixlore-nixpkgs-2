From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update alsa packages
Date: Sun, 09 Jan 2022 15:12:42 +0000
Message-ID: <151357.rc780793879@nixpkgs.nixlore.dev>
In-Reply-To: <151357.rc778978840@nixpkgs.nixlore.dev>
References: <151357@nixpkgs.nixlore.dev> <151357.rc778978840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151357#discussion_r780793879
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/alsa-project/alsa-firmware/default.nix b/pkgs/os-specific/linux/alsa-project/alsa-firmware/default.nix
> @@ -1,20 +1,16 @@
> [...]
>  
> -  patches = [ (fetchpatch {
> -    url = "https://github.com/alsa-project/alsa-firmware/commit/a8a478485a999ff9e4a8d8098107d3b946b70288.patch";
> -    sha256 = "0zd7vrgz00hn02va5bkv7qj2395a1rl6f8jq1mwbryxs7hiysb78";
> -  }) ];
> -
> -  nativeBuildInputs = [ autoreconfHook buildPackages.stdenv.cc ];
> +  depsBuildBuild = [ buildPackages.stdenv.cc ];

if a compiler is needed for `buildplatform -> buildplatform` then 
`depsBuildBuild = [ buildPackages.stdenv.cc ]; ` is used
