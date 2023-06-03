From: "cript0nauta" <cript0nauta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vokoscreen: use ffmpeg full variant
Date: Sat, 03 Jun 2023 02:04:10 +0000
Message-ID: <233825.rc1215110609@nixpkgs.nixlore.dev>
In-Reply-To: <233825.rc1205943394@nixpkgs.nixlore.dev>
References: <233825@nixpkgs.nixlore.dev> <233825.rc1205943394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233825#discussion_r1215110609
X-GitHub-Login: cript0nauta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -39895,7 +39895,9 @@ with pkgs;
>  
>    vivisect = with python3Packages; toPythonApplication (vivisect.override { withGui = true; });
>  
> -  vokoscreen = libsForQt5.callPackage ../applications/video/vokoscreen { };
> +  vokoscreen = libsForQt5.callPackage ../applications/video/vokoscreen {
> +    ffmpeg = ffmpeg_4-full;

Good point. I've just confirmed the change works with both ffmpeg 4 and 5, and changed the params to use `ffmpeg-full`.
