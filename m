From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] webkitgtk: fix build on darwin
Date: Sun, 14 Mar 2021 00:17:03 +0000
Message-ID: <116233.rc593819032@nixpkgs.nixlore.dev>
In-Reply-To: <116233.rc593818661@nixpkgs.nixlore.dev>
References: <116233@nixpkgs.nixlore.dev> <116233.rc593818661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116233#discussion_r593819032
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
> @@ -63,20 +64,45 @@ stdenv.mkDerivation rec {
> [...]
> +  patches = optionals stdenv.hostPlatform.isLinux [
>      (substituteAll {
>        src = ./fix-bubblewrap-paths.patch;
>        inherit (builtins) storeDir;
>      })
>      ./libglvnd-headers.patch
> -  ];
> +    ./darwin/patch-WTF-wtf-Randomdevice.diff

Yes, I will once I get it building. These patches are all taken from the MacPort of nyxt browser (https://source.atlas.engineer/view/repository/macports-port), however, the maintainer of the MacPort will not be continuing packaging it, so I put this in tree until we either get them upstream which the WebKitGTK maintainers are amenable to (these are for MacOS compatibility not for nix) or find another home for them where we can keep them up to date.
