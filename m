From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] pulseaudio: 14.2 -> 15.0, switch to meson, enable tests
Date: Thu, 24 Mar 2022 06:41:44 +0000
Message-ID: <160097.rc833965955@nixpkgs.nixlore.dev>
In-Reply-To: <160097.rc833944335@nixpkgs.nixlore.dev>
References: <160097@nixpkgs.nixlore.dev> <160097.rc833944335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160097#discussion_r833965955
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
> @@ -62,53 +69,47 @@ stdenv.mkDerivation rec {
> [...]
> +    "-Dsysconfdir=/etc"
> +    "-Dsysconfdir_install=${placeholder "out"}/etc"
> +    "-Dudevrulesdir=${placeholder "out"}/lib/udev/rules.d"
> +  ]
> +    ++ lib.optional (stdenv.isLinux && useSystemd) "-Dsystemduserunitdir=${placeholder "out"}/lib/systemd/user"
> +    ;
>  
>    enableParallelBuilding = true;

removed
