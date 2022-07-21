From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangohud: Build mangoapp and mangohudctl for gamescope integration
Date: Thu, 21 Jul 2022 22:30:03 +0000
Message-ID: <182378.rc927150432@nixpkgs.nixlore.dev>
In-Reply-To: <182378.patch.3705020d9706@nixpkgs.nixlore.dev>
References: <182378@nixpkgs.nixlore.dev> <182378.patch.3705020d9706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182378#discussion_r927150432
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/mangohud/default.nix b/pkgs/tools/graphics/mangohud/default.nix
> @@ -140,6 +162,10 @@ in stdenv.mkDerivation rec {
>      wrapProgram "$out/bin/mangohud" \
>        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ addOpenGLRunpath.driverLink ]} \
>        --prefix XDG_DATA_DIRS : "$out/share"
> +  '' + lib.optionalString (gamescopeSupport && stdenv.hostPlatform.system == "x86_64-linux") ''

Was the `stdenv.hostPlatform.system == "x86_64-linux"` part copied from the `postInstall` section? I think we'd want to wrap this regardless of platform like we do for the mangohud binary.
