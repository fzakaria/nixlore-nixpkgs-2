From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: fix *.desktop files Exec commands
Date: Sat, 22 Oct 2022 07:41:55 +0000
Message-ID: <196994.rc1002393711@nixpkgs.nixlore.dev>
In-Reply-To: <196994.rc1002101852@nixpkgs.nixlore.dev>
References: <196994@nixpkgs.nixlore.dev> <196994.rc1002101852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196994#discussion_r1002393711
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
> @@ -364,6 +364,11 @@ in
>      ln -s $out/bin/soffice $out/bin/libreoffice
>      ln -s $out/lib/libreoffice/share/xdg $out/share/applications
>  
> +    for f in $out/share/applications/*.desktop; do
> +      substituteInPlace "$f" \
> +        --replace "Exec=libreoffice${major}.${minor}"    "Exec=$out/bin/soffice"

wow, that is just another rabbit hole..I guess the easiest thing is to leave it at `"Exec=libreoffice"` then..
