From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] satysfi: rewrite with buildDunePackage
Date: Sun, 22 Jan 2023 02:45:48 +0000
Message-ID: <212034.rc1083382175@nixpkgs.nixlore.dev>
In-Reply-To: <212034.patch.185ea78a2a0e@nixpkgs.nixlore.dev>
References: <212034@nixpkgs.nixlore.dev> <212034.patch.185ea78a2a0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212034#discussion_r1083382175
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/satysfi/default.nix b/pkgs/tools/typesetting/satysfi/default.nix
> @@ -51,23 +52,24 @@ in
> [...]
> +      batteries camlimages core_kernel ppx_deriving uutf omd re
>      ]);
>  
> -    installPhase = ''
> -      cp -r ${ipaexfont}/share/fonts/opentype/* lib-satysfi/dist/fonts/
> -      cp -r ${junicode}/share/fonts/junicode-ttf/* lib-satysfi/dist/fonts/
> -      cp -r ${lmodern}/share/fonts/opentype/public/lm/* lib-satysfi/dist/fonts/
> -      cp -r ${lmmath}/share/fonts/opentype/latinmodern-math.otf lib-satysfi/dist/fonts/

The double copy is avoided here: one time to `lib-satysfi/dist/fonts/` and after the whole folder is copied. So the font are directly copied to the right place.
