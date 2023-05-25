From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vokoscreen: use ffmpeg full variant
Date: Thu, 25 May 2023 19:48:36 +0000
Message-ID: <233825.rc1205943394@nixpkgs.nixlore.dev>
In-Reply-To: <233825.patch.aae46b3b3437@nixpkgs.nixlore.dev>
References: <233825@nixpkgs.nixlore.dev> <233825.patch.aae46b3b3437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233825#discussion_r1205943394
X-GitHub-Login: wegank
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

Is it really requiring `ffmpeg_4-full` instead of `ffmpeg-full`?
