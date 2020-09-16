From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atom, atom-beta: fix not working file deletion
Date: Wed, 16 Sep 2020 21:21:54 +0000
Message-ID: <98124.rc489761706@nixpkgs.nixlore.dev>
In-Reply-To: <98124.patch.d2a975169a73@nixpkgs.nixlore.dev>
References: <98124@nixpkgs.nixlore.dev> <98124.patch.d2a975169a73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98124#discussion_r489761706
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/atom/default.nix b/pkgs/applications/editors/atom/default.nix
> @@ -54,7 +54,7 @@ let
>  
>      preFixup = ''
>        gappsWrapperArgs+=(
> -        --prefix "PATH" : "${gvfs}/bin"
> +        --prefix "PATH" : "${glib}/bin"

```suggestion
        --prefix "PATH" : "${glib.bin}/bin"
```

just to be certain. and can a comment also be added? (for gio)
