From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] bespokesynth: 1.0 -> 1.1.0. Fixing issues with file loading
Date: Mon, 06 Dec 2021 00:31:14 +0000
Message-ID: <144708.rc762640668@nixpkgs.nixlore.dev>
In-Reply-To: <144708.rc762629003@nixpkgs.nixlore.dev>
References: <144708@nixpkgs.nixlore.dev> <144708.rc762629003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144708#discussion_r762640668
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

Should work, at least on x86_64-darwin: [0001-bespokesynth-fix-darwin-support.patch.txt](https://github.com/NixOS/nixpkgs/files/7657121/0001-bespokesynth-fix-darwin-support.patch.txt)

This still uses `${buildType}` in some added code, might have to change that when you fix the first comment I left.

![Screenshot_macOS_2021-12-06_01:02:43](https://user-images.githubusercontent.com/23431373/144770465-f271725e-7a52-40b9-b4d4-36930a5a29ba.png)
