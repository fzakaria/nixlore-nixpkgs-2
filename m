From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.video-cutter: init at unstable-2021-02-03
Date: Wed, 24 Nov 2021 21:09:32 +0000
Message-ID: <146931.rc756421882@nixpkgs.nixlore.dev>
In-Reply-To: <146931.patch.a015fa411c53@nixpkgs.nixlore.dev>
References: <146931@nixpkgs.nixlore.dev> <146931.patch.a015fa411c53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146931#discussion_r756421882
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/cutter.nix b/pkgs/applications/video/mpv/scripts/cutter.nix
> @@ -0,0 +1,47 @@
> [...]
> +    substituteInPlace cutter.lua \
> +      --replace '~/.config/mpv/scripts/c_concat.sh' '${placeholder "out"}/share/mpv/scripts/c_concat.sh'
> +
> +    # needs to be ran separately so that we can replace everything, and not every single mention explicitly
> +    # original script places them in the scripts folder, just spawning unnecessary errors
> +    # i know that hardcoding .config and especially the .mpv directory isn't best practice, but I didn't want to deviate too much from upstream
> +    substituteInPlace cutter.lua \
> +      --replace '~/.config/mpv/scripts' '~/.config/mpv/cutter'

this should probably be XDG_CONFIG_HOME
```suggestion
      --replace '~/.config/mpv/scripts' "''${XDG_CONFIG_HOME:-~/.config}/mpv/cutter"
```
