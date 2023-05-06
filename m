From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ani-cli: cleanup package
Date: Sat, 06 May 2023 10:22:49 +0000
Message-ID: <230301.rc1186676386@nixpkgs.nixlore.dev>
In-Reply-To: <230301.patch.41879a9237b3@nixpkgs.nixlore.dev>
References: <230301@nixpkgs.nixlore.dev> <230301.patch.41879a9237b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230301#discussion_r1186676386
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/ani-cli/default.nix b/pkgs/applications/video/ani-cli/default.nix
> @@ -22,16 +30,17 @@ stdenvNoCC.mkDerivation rec {
> [...]
> +  buildInputs = [ gnugrep gnused curl fzf ffmpeg aria2 ]
> +                ++ lib.optional (player == "mpv") mpv
> +                ++ lib.optional (player == "vlc") vlc
> +                ++ lib.optional (player == "iina") iina
> +                ++ lib.optional (chromecast != "false") catt
> +                ++ lib.optional (sync != "false") syncplay;
>  
>    installPhase = ''

Please don't remove runHooks. This prevents users from setting `preInstall` and `postInstall`.
