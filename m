From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-music: use system electron
Date: Thu, 19 Oct 2023 01:34:30 +0000
Message-ID: <260995.rc1364768663@nixpkgs.nixlore.dev>
In-Reply-To: <260995.rc1361030585@nixpkgs.nixlore.dev>
References: <260995@nixpkgs.nixlore.dev> <260995.rc1361030585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260995#discussion_r1364768663
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/youtube-music/default.nix b/pkgs/applications/audio/youtube-music/default.nix
> @@ -1,44 +1,88 @@
> [...]
> +
>    meta = with lib; {
>      description = "Electron wrapper around YouTube Music";
>      homepage = "https://th-ch.github.io/youtube-music/";
>      license = licenses.mit;
> -    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> -    platforms = platforms.linux;
> +    inherit (electron.meta) platforms;

> `electron` doesn't support macos. This package should support macos.

`electron` does support macOS, though `electron.meta.platforms` probably won't give darwin when evaluated on Linux.
