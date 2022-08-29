From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_wibo:_0.2.0_=E2=86=92_0.2.4?=
Date: Mon, 29 Aug 2022 17:28:53 +0000
Message-ID: <188797.rc957612620@nixpkgs.nixlore.dev>
In-Reply-To: <188797.patch.84a4b6598a0e@nixpkgs.nixlore.dev>
References: <188797@nixpkgs.nixlore.dev> <188797.patch.84a4b6598a0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188797#discussion_r957612620
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/wibo/default.nix b/pkgs/applications/emulators/wibo/default.nix
> @@ -1,24 +1,40 @@
> [...]
> +    unzip
>    ];
>  
> +  doCheck = true;
> +  # Test step from https://github.com/decompals/wibo/blob/main/.github/workflows/ci.yml
> +  checkPhase = let
> +    gc = fetchurl {
> +      url = "https://cdn.discordapp.com/attachments/727918646525165659/917185027656286218/GC_WII_COMPILERS.zip";

These are unfree and should probably not be fetched on hydra, although the testing is helpful.
