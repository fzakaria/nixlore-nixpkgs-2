From: "fee1-dead" <fee1-dead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-music: use system electron
Date: Thu, 19 Oct 2023 09:39:34 +0000
Message-ID: <260995.rc1365218428@nixpkgs.nixlore.dev>
In-Reply-To: <260995.rc1361030585@nixpkgs.nixlore.dev>
References: <260995@nixpkgs.nixlore.dev> <260995.rc1361030585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260995#discussion_r1365218428
X-GitHub-Login: fee1-dead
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

Oh huh. I thought it only supported linux given the result from search.nixos.org. I don't have a MacOS machine available to test this, if you could test this on a macos machine that would be very nice.
