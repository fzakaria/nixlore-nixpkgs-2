From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tesseract: fix missing utilities
Date: Sun, 05 Mar 2023 13:45:49 +0000
Message-ID: <219680.rc1125669725@nixpkgs.nixlore.dev>
In-Reply-To: <219680.patch.f5bf957d0cad@nixpkgs.nixlore.dev>
References: <219680@nixpkgs.nixlore.dev> <219680.patch.f5bf957d0cad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219680#discussion_r1125669725
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/tesseract/wrapper.nix b/pkgs/applications/graphics/tesseract/wrapper.nix
> @@ -21,6 +21,8 @@ let
>      buildCommand = ''
>        makeWrapper {$tesseractBase,$out}/bin/tesseract --set-default TESSDATA_PREFIX $out/share/tessdata
>  
> +      cp -n $tesseractBase/bin/* $out/bin/

Why `-n`?
