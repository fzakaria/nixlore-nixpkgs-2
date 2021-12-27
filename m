From: "hirenashah" <hirenashah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sfizz: 0.5.1 -> 1.1.1
Date: Mon, 27 Dec 2021 22:04:27 +0000
Message-ID: <152092.rc775657365@nixpkgs.nixlore.dev>
In-Reply-To: <152092.rc775278673@nixpkgs.nixlore.dev>
References: <152092@nixpkgs.nixlore.dev> <152092.rc775278673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152092#discussion_r775657365
X-GitHub-Login: hirenashah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sfizz/default.nix b/pkgs/applications/audio/sfizz/default.nix
> @@ -37,18 +35,18 @@ stdenv.mkDerivation rec {
> [...]
> +    pango
>    ];
>    nativeBuildInputs = [ cmake pkg-config ];
>  
>    postPatch = ''
> -  substituteInPlace editor/external/vstgui4/vstgui/lib/platform/linux/x11fileselector.cpp \
> -    --replace '"/usr/bin/zenity' '"${gnome.zenity}/bin/zenity'
> +    substituteInPlace plugins/editor/external/vstgui4/vstgui/lib/platform/linux/x11fileselector.cpp \

Did you try this branch? I don't have zenity available system wide anymore and the change I made on line 43-44 seems to have resolved it for me.
