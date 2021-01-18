From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: remove swaybg from path
Date: Mon, 18 Jan 2021 16:31:48 +0000
Message-ID: <109647.rc559684579@nixpkgs.nixlore.dev>
In-Reply-To: <109647.rc559656122@nixpkgs.nixlore.dev>
References: <109647@nixpkgs.nixlore.dev> <109647.rc559656122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109647#discussion_r559684579
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/default.nix b/pkgs/applications/window-managers/sway/default.nix
> @@ -21,6 +21,10 @@ stdenv.mkDerivation rec {
>      ./load-configuration-from-etc.patch
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace sway/config.c --replace '"swaybg"' '"${swaybg}/bin/swaybg"'

It's probably feasible to just use the Nix version of `substituteAll` directly in `patches`. I grepped through nixpkgs for instances of this and it seems to be a commonly used solution.
