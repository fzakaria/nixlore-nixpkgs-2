From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] bespokesynth: 1.0 -> 1.1.0. Fixing issues with file loading
Date: Sun, 05 Dec 2021 23:01:13 +0000
Message-ID: <144708.rc762629003@nixpkgs.nixlore.dev>
In-Reply-To: <144708.patch.4ceb6608439a@nixpkgs.nixlore.dev>
References: <144708@nixpkgs.nixlore.dev> <144708.patch.4ceb6608439a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144708#discussion_r762629003
X-GitHub-Login: OPNA2608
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

There are many Linux-exclusive dependencies in this package so it won't even evaluate on other platforms (i.e. Darwin). I'll attach a patch for Darwin support soon.
