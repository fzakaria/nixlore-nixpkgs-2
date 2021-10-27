From: "thblt" <thblt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auto-multiple-choice: init at 1.5.1
Date: Wed, 27 Oct 2021 20:58:13 +0000
Message-ID: <143160.rc737841809@nixpkgs.nixlore.dev>
In-Reply-To: <143160.rc737836414@nixpkgs.nixlore.dev>
References: <143160@nixpkgs.nixlore.dev> <143160.rc737836414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143160#discussion_r737841809
X-GitHub-Login: thblt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/auto-multiple-choice/default.nix b/pkgs/applications/misc/auto-multiple-choice/default.nix
> @@ -0,0 +1,166 @@
> [...]
> +    "METAINFODIR=/share/metainfo"
> +    "ICONSDIR=/share/auto-multiple-choice/icons"
> +    "APPICONDIR=/share/icons/hicolor"
> +    "LOCALEDIR=/share/locale"
> +    "MODELSDIR=/share/auto-multiple-choice/models"
> +    "DOCDIR=/share/doc/auto-multiple-choice"
> +    "SHARED_MIMEINFO_DIR=/share/mime/packages"
> +    "LANG_GTKSOURCEVIEW_DIR=/share/gtksourceview-4/language-specs"

I'm afraid so. The makefile is quite primitive, and doesn't support $PREFIX or anything more sophisticated than $DESTDIR. This list comes from [here](https://gitlab.com/jojo_boulix/auto-multiple-choice/-/blob/master/Makefile.conf#L33-68), all I've done is systematically removing the /usr prefix. 

Another possible solution would be to include [Makefile-portable.conf](https://gitlab.com/jojo_boulix/auto-multiple-choice/-/blob/master/Makefile-portable.conf), maybe by patching `Makefile`, but I don't know if it's such a good idea.
