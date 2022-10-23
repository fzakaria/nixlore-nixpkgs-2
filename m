From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Use ffmpeg-headless where applicable.
Date: Sun, 23 Oct 2022 22:26:16 +0000
Message-ID: <197304.rc1002782019@nixpkgs.nixlore.dev>
In-Reply-To: <197304.patch.05a5700ae285@nixpkgs.nixlore.dev>
References: <197304@nixpkgs.nixlore.dev> <197304.patch.05a5700ae285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197304#discussion_r1002782019
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18578,7 +18574,9 @@ with pkgs;
>      ffmpeg = ffmpeg_5;
>    };
>  
> -  ffmpegthumbnailer = callPackage ../development/libraries/ffmpegthumbnailer { };
> +  ffmpegthumbnailer = callPackage ../development/libraries/ffmpegthumbnailer {
> +    ffmpeg = ffmpeg-headless;
> +  };

Nit: I typically prefer making the package itself explicitly depend on the package variant; tweaking its inputs.
