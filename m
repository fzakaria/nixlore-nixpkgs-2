From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Fix breaking change in lv2 1.18.0
Date: Mon, 08 Jun 2020 22:41:34 +0000
Message-ID: <89545.rc437040740@nixpkgs.nixlore.dev>
In-Reply-To: <89545.rc436802593@nixpkgs.nixlore.dev>
References: <89545@nixpkgs.nixlore.dev> <89545.rc436802593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89545#discussion_r437040740
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/eq10q/default.nix b/pkgs/applications/audio/eq10q/default.nix
> @@ -9,7 +9,9 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ pkgconfig ];
> -  buildInputs = [ cmake fftw gtkmm2 libxcb lv2 xorg.libpthreadstubs xorg.libXdmcp xorg.libxshmfence ];
> +  # lv2 1.18.0 has a breaking change, and the usual patch doesn't work here, see:
> +  # https://sourceforge.net/p/eq10q/bugs/23/

Thanks, done!
