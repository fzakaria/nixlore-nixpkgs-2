From: "hirenashah" <hirenashah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sfizz: 0.5.1 -> 1.1.1
Date: Sun, 26 Dec 2021 19:46:22 +0000
Message-ID: <152092.rc775278673@nixpkgs.nixlore.dev>
In-Reply-To: <152092.patch.e45c8b84a087@nixpkgs.nixlore.dev>
References: <152092@nixpkgs.nixlore.dev> <152092.patch.e45c8b84a087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152092#discussion_r775278673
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

> I've also ried to update, but ran into [sfztools/sfizz#505 (comment)](https://github.com/sfztools/sfizz/issues/505#issuecomment-988868693). This PR has the same issue: when zenity is not in the path, the plugin isn't able to call it, even with the patching.

I had zenity available system wide which is why I didn't notice the problem. I think I've somehow fixed the issue with the file dialog not showing but the fix on this line doesn't seem correct.
