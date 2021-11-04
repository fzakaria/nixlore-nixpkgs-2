From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Fix unsafe concatenation of $LD_LIBRARY_PATH, round 2
Date: Thu, 04 Nov 2021 23:22:32 +0000
Message-ID: <144671.rc743268559@nixpkgs.nixlore.dev>
In-Reply-To: <144671.patch.e12f4db55640@nixpkgs.nixlore.dev>
References: <144671@nixpkgs.nixlore.dev> <144671.patch.e12f4db55640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144671#discussion_r743268559
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/gamemode/preload-nix-workaround.patch b/pkgs/tools/games/gamemode/preload-nix-workaround.patch
> @@ -6,7 +6,7 @@ index 573b3e4..6f2799e 100755
>   
>   # ld will find the right path to load the library, including for 32-bit apps.
>   LD_PRELOAD="${GAMEMODEAUTO_NAME}${LD_PRELOAD:+:$LD_PRELOAD}"
> -+LD_LIBRARY_PATH="@libraryPath@${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
> ++LD_LIBRARY_PATH="@libraryPath@${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH"

(This was fine either way, but the latter avoids false positives when grepping for `:\$LD_LIBRARY_PATH` to find real problems.)
