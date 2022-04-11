From: "podocarp" <podocarp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sioyek: init at 1.1.0
Date: Mon, 11 Apr 2022 00:57:52 +0000
Message-ID: <167023.rc846879638@nixpkgs.nixlore.dev>
In-Reply-To: <167023.rc846764351@nixpkgs.nixlore.dev>
References: <167023@nixpkgs.nixlore.dev> <167023.rc846764351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167023#discussion_r846879638
X-GitHub-Login: podocarp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sioyek/default.nix b/pkgs/applications/misc/sioyek/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  nativeBuildInputs = [ installShellFiles wrapQtAppsHook qmake ];
> +
> +  postPatch = ''
> +    substituteInPlace pdf_viewer_build_config.pro \
> +      --replace "-lmupdf-threads" "-lfreetype -lgumbo -ljbig2dec -lopenjp2 -ljpeg"
> +    substituteInPlace pdf_viewer/main.cpp \
> +      --replace "/usr/share/sioyek" "$out/share" \
> +      --replace "/etc/sioyek" "$out/etc"

Yes, these files in /etc are default keybinds and configs, and should not be changed. 
The user configs are located at `$HOME/.local/share/sioyek/`: https://github.com/ahrm/sioyek/blob/main/pdf_viewer/main.cpp#L233
I intend to write a home manager module for this after this is merged.
