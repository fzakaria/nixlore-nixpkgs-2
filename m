From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpsoffice: fix auto-patchelf dependencies
Date: Wed, 25 Jan 2023 11:01:58 +0000
Message-ID: <212576.rc1086495216@nixpkgs.nixlore.dev>
In-Reply-To: <212576.patch.1388b62e97d0@nixpkgs.nixlore.dev>
References: <212576@nixpkgs.nixlore.dev> <212576.patch.1388b62e97d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212576#discussion_r1086495216
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/wpsoffice/default.nix b/pkgs/applications/office/wpsoffice/default.nix
> @@ -83,6 +83,13 @@ stdenv.mkDerivation rec {
> [...]
>    dontWrapGApps = true;
>  
> +  preFixup = ''
> +    # The following libraries need libtiff.so.5, but nixpkgs provides libtiff.so.6
> +    patchelf --replace-needed libtiff.so.5 libtiff.so $out/opt/kingsoft/wps-office/office6/libpdfmain.so
> +    patchelf --replace-needed libtiff.so.5 libtiff.so $out/opt/kingsoft/wps-office/office6/libqpdfpaint.so
> +    patchelf --replace-needed libtiff.so.5 libtiff.so $out/opt/kingsoft/wps-office/office6/qt/plugins/imageformats/libqtiff.so
> +  '';

patchelf accepts multiple filenames as arguments.
