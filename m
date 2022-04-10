From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sioyek: init at 1.1.0
Date: Sun, 10 Apr 2022 11:30:31 +0000
Message-ID: <167023.rc846764351@nixpkgs.nixlore.dev>
In-Reply-To: <167023.patch.e420804ed7e2@nixpkgs.nixlore.dev>
References: <167023@nixpkgs.nixlore.dev> <167023.patch.e420804ed7e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167023#discussion_r846764351
X-GitHub-Login: symphorien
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

For other reviewers: sioyek apparently also looks at /etc/xdg so this does not prevent global configuration.
