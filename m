From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-music: use system electron
Date: Mon, 16 Oct 2023 17:33:55 +0000
Message-ID: <260995.rc1361030585@nixpkgs.nixlore.dev>
In-Reply-To: <260995.patch.1451ba6dfe08@nixpkgs.nixlore.dev>
References: <260995@nixpkgs.nixlore.dev> <260995.patch.1451ba6dfe08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260995#discussion_r1361030585
X-GitHub-Login: SuperSandro2000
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

If it doesn't support macos shouldn't we mark it broken for that?
