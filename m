From: "ianmjones" <ianmjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: fix *.desktop files Exec commands
Date: Sat, 22 Oct 2022 10:26:46 +0000
Message-ID: <196994.rc1002437272@nixpkgs.nixlore.dev>
In-Reply-To: <196994.rc1002101852@nixpkgs.nixlore.dev>
References: <196994@nixpkgs.nixlore.dev> <196994.rc1002101852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196994#discussion_r1002437272
X-GitHub-Login: ianmjones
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

Thanks @symphorien, good info!

I've put `Exec` back to using `libreoffice`.
