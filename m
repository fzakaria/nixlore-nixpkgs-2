From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shutter: 0.94.3 -> 0.97
Date: Tue, 03 Aug 2021 21:01:29 +0000
Message-ID: <132565.rc682099501@nixpkgs.nixlore.dev>
In-Reply-To: <132565.rc682093272@nixpkgs.nixlore.dev>
References: <132565@nixpkgs.nixlore.dev> <132565.rc682093272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132565#discussion_r682099501
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/shutter/default.nix b/pkgs/applications/graphics/shutter/default.nix
> @@ -1,39 +1,104 @@
> [...]
>  
> -    wrapProgram $out/bin/shutter \
> -      --set PERL5LIB "${perlPackages.makePerlPath perlModules}" \
> -      --prefix PATH : "${imagemagick.out}/bin" \
> -      --suffix XDG_DATA_DIRS : "${hicolor-icon-theme}/share" \
> -      --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE"
> +  postPatch = ''
> +    patchShebangs .

https://github.com/shutter-project/shutter/blob/master/po2mo.sh
made it explicit
