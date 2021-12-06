From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] bespokesynth: 1.0 -> 1.1.0. Fixing issues with file loading
Date: Mon, 06 Dec 2021 15:26:42 +0000
Message-ID: <144708.rc763110982@nixpkgs.nixlore.dev>
In-Reply-To: <144708.rc762629003@nixpkgs.nixlore.dev>
References: <144708@nixpkgs.nixlore.dev> <144708.rc762629003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144708#discussion_r763110982
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bespokesynth/default.nix b/pkgs/applications/audio/bespokesynth/default.nix
> @@ -50,70 +28,69 @@ let
> [...]
> -      # This package is unfree and not distributable due to the license of VST2.
> -      # see #145607
> -      unfree
> -    ];
> -    maintainers = with maintainers; [ astro ];
> +    ] ++ lib.optional enableVST2 unfree;
> +    maintainers = with maintainers; [ astro tobiasBora ];
>      platforms = platforms.all;

thanks a lot for this. Unfortunately I'm very busy in the next 2 weeks, would you mind pushing your patch on the branch https://github.com/tobiasBora/nixpkgs/tree/bespoke_synth_zenity as a PR so that I can accept it in a single click? (that way it will be added to this PR) Also, feel free to adapt the `cmakeFlag` as you wish.
