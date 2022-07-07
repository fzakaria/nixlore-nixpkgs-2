From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] media-downloader: init at 2.4.0
Date: Thu, 07 Jul 2022 01:53:08 +0000
Message-ID: <179851.rc915380792@nixpkgs.nixlore.dev>
In-Reply-To: <179851.rc914296773@nixpkgs.nixlore.dev>
References: <179851@nixpkgs.nixlore.dev> <179851.rc914296773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179851#discussion_r915380792
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/media-downloader/default.nix b/pkgs/applications/video/media-downloader/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  nativeBuildInputs = [ cmake qt5.wrapQtAppsHook ];
> +
> +  preFixup = ''
> +    qtWrapperArgs+=(
> +    --prefix PATH : "${lib.makeBinPath [ ffmpeg-full aria2 yt-dlp python3 ]}"
> +    )
> +  '';
> +

Darwin marked, maybe consider add `nix-update-script` next time.
