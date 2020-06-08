From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Fix breaking change in lv2 1.18.0
Date: Mon, 08 Jun 2020 15:38:20 +0000
Message-ID: <89545.rc436802593@nixpkgs.nixlore.dev>
In-Reply-To: <89545.patch.28a142050d1d@nixpkgs.nixlore.dev>
References: <89545@nixpkgs.nixlore.dev> <89545.patch.28a142050d1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89545#discussion_r436802593
X-GitHub-Login: jtojnar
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

Looks like it uses `const _LV2UI_Descriptor` instead of `const struct _LV2UI_Descriptor`:

https://sourceforge.net/p/eq10q/code/HEAD/tree/trunk/gui/eq10q_ui.cpp#l41
