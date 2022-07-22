From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangohud: Build mangoapp and mangohudctl for gamescope integration
Date: Fri, 22 Jul 2022 04:20:57 +0000
Message-ID: <182378.rc927276022@nixpkgs.nixlore.dev>
In-Reply-To: <182378.rc927150432@nixpkgs.nixlore.dev>
References: <182378@nixpkgs.nixlore.dev> <182378.rc927150432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182378#discussion_r927276022
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/mangohud/default.nix b/pkgs/tools/graphics/mangohud/default.nix
> @@ -140,6 +162,10 @@ in stdenv.mkDerivation rec {
>      wrapProgram "$out/bin/mangohud" \
>        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ addOpenGLRunpath.driverLink ]} \
>        --prefix XDG_DATA_DIRS : "$out/share"
> +  '' + lib.optionalString (gamescopeSupport && stdenv.hostPlatform.system == "x86_64-linux") ''

The `mangoapp` executable is only built on 64-bit platforms, and it doesn't exist otherwise. Let's check for its existence in the script instead so it's less likely to break.
