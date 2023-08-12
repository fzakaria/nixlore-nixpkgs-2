From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildFlutterApplication: Wrap buildDartApplication
Date: Sat, 12 Aug 2023 15:59:52 +0000
Message-ID: <231483.rc1292356098@nixpkgs.nixlore.dev>
In-Reply-To: <231483.rc1199212955@nixpkgs.nixlore.dev>
References: <231483@nixpkgs.nixlore.dev> <231483.rc1199212955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231483#discussion_r1292356098
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/flutter/default.nix b/pkgs/build-support/flutter/default.nix
> @@ -29,131 +17,54 @@ let
> [...]
> 
> -    passthru = {
> -      inherit (deps) depsListFile;
> -    };
> -  });
> +    # remove stuff like /build/source/packages/ubuntu_desktop_installer/linux/flutter/ephemeral
> +    for f in $(find $out/app -executable -type f); do
> +      if patchelf --print-rpath "$f" | grep /build; then # this ignores static libs (e,g. libapp.so) also

The /build folder is not used on macOS, so that would be good to fix. But in another PR.
