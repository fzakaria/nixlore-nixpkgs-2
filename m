From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomecast: fix missing pixbuf module
Date: Mon, 08 Feb 2021 18:51:59 +0000
Message-ID: <112325.rc572287791@nixpkgs.nixlore.dev>
In-Reply-To: <112325.rc572135933@nixpkgs.nixlore.dev>
References: <112325@nixpkgs.nixlore.dev> <112325.rc572135933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112325#discussion_r572287791
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gnomecast/default.nix b/pkgs/applications/video/gnomecast/default.nix
> @@ -17,7 +17,10 @@ buildPythonApplication rec {
>    ];
>  
>    preFixup = ''
> -    gappsWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ ffmpeg_3 ]})
> +    gappsWrapperArgs+=( \
> +      --set GDK_PIXBUF_MODULE_FILE ${librsvg.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache \

It isn't, good catch! I think I just copy pasted this line from elsewhere while trying to figure out the issue. Pushed a commit to remove the `.out`.
