From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzflag: install desktop file and icon; enable parallel building
Date: Sun, 21 Mar 2021 03:39:51 +0000
Message-ID: <112719.rc598215103@nixpkgs.nixlore.dev>
In-Reply-To: <112719.rc575308005@nixpkgs.nixlore.dev>
References: <112719@nixpkgs.nixlore.dev> <112719.rc575308005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112719#discussion_r598215103
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/bzflag/default.nix b/pkgs/games/bzflag/default.nix
> @@ -15,6 +15,17 @@ stdenv.mkDerivation rec {
>    buildInputs = [ curl SDL2 libGLU libGL glew ncurses c-ares ]
>      ++ lib.optionals stdenv.isDarwin [ Carbon CoreServices ];
>  
> +  enableParallelBuilding = true;
> +
> +  postBuild = ''
> +    make -C misc bzflag.desktop

See https://github.com/NixOS/nixpkgs/blob/c83315ed5d7aa1fd203f1739d7cb4638816895ea/pkgs/applications/audio/mpg321/default.nix#L34
