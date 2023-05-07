From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ani-cli: cleanup package
Date: Sun, 07 May 2023 19:05:21 +0000
Message-ID: <230301.rc1186899944@nixpkgs.nixlore.dev>
In-Reply-To: <230301.patch.41879a9237b3@nixpkgs.nixlore.dev>
References: <230301@nixpkgs.nixlore.dev> <230301.patch.41879a9237b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230301#discussion_r1186899944
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/ani-cli/default.nix b/pkgs/applications/video/ani-cli/default.nix
> @@ -22,14 +30,20 @@ stdenvNoCC.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ makeWrapper ];
> +  runtimeDependencies = [ gnugrep gnused curl fzf ffmpeg aria2 ]
> +    ++ lib.optional (player == "mpv") mpv
> +    ++ lib.optional (player == "vlc") vlc
> +    ++ lib.optional (player == "iina") iina

Probably an assertion before `stdenvNoCC.mkDerivation` that `player` is one of the three.
