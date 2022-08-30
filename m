From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_wibo:_0.2.0_=E2=86=92_0.2.4?=
Date: Tue, 30 Aug 2022 17:08:25 +0000
Message-ID: <188797.rc958733940@nixpkgs.nixlore.dev>
In-Reply-To: <188797.rc957612620@nixpkgs.nixlore.dev>
References: <188797@nixpkgs.nixlore.dev> <188797.rc957612620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188797#discussion_r958733940
X-GitHub-Login: sikmir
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

In such case `allowUnfree = true` will be required, despite the fact that `doCheck = false;`. I don't think it's good, since wibo is actually free (MIT).
