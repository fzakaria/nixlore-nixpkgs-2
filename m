From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: fix *.desktop files Exec commands
Date: Fri, 21 Oct 2022 11:36:14 +0000
Message-ID: <196994.rc1001686554@nixpkgs.nixlore.dev>
In-Reply-To: <196994.patch.10a81d17628b@nixpkgs.nixlore.dev>
References: <196994@nixpkgs.nixlore.dev> <196994.patch.10a81d17628b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196994#discussion_r1001686554
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
> @@ -364,6 +364,12 @@ in
>      ln -s $out/bin/soffice $out/bin/libreoffice
>      ln -s $out/lib/libreoffice/share/xdg $out/share/applications
>  
> +    for f in $out/share/applications/*.desktop; do
> +      substituteInPlace "$f" \
> +        --replace "Exec=libreofficedev${major}.${minor}" "Exec=libreoffice" \
> +        --replace "Exec=libreoffice${major}.${minor}"    "Exec=libreoffice"

```suggestion
        --replace "Exec=libreoffice${major}.${minor}"    "Exec=$out/bin/soffice"
```
