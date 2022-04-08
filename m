From: "podocarp" <podocarp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sioyek: init at 1.1.0
Date: Fri, 08 Apr 2022 12:35:06 +0000
Message-ID: <167023.rc846066509@nixpkgs.nixlore.dev>
In-Reply-To: <167023.rc841246756@nixpkgs.nixlore.dev>
References: <167023@nixpkgs.nixlore.dev> <167023.rc841246756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167023#discussion_r846066509
X-GitHub-Login: podocarp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sioyek/default.nix b/pkgs/applications/misc/sioyek/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    sed -i 's/-lmupdf-threads/-lfreetype -lgumbo -ljbig2dec -lopenjp2 -ljpeg/' pdf_viewer_build_config.pro
> +    qmake pdf_viewer_build_config.pro
> +    make
> +  '';
> +
> +  installPhase = ''
> +    install -Dm755 sioyek $out/bin/sioyek
> +    install -Dm644 tutorial.pdf $out/bin/tutorial.pdf

This file is the first file to be loaded on a fresh install. The search paths are a bit strange, I couldn't get it to find the file using anything else other than just `/bin/`.
