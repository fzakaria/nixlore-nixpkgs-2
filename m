From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flutter: add darwin support
Date: Wed, 05 Jul 2023 10:20:15 +0000
Message-ID: <210067.rc1252890987@nixpkgs.nixlore.dev>
In-Reply-To: <210067.r1514141743@nixpkgs.nixlore.dev>
References: <210067@nixpkgs.nixlore.dev> <210067.r1514141743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210067#discussion_r1252890987
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/patches/flutter310/move-cache.patch b/pkgs/development/compilers/flutter/patches/flutter310/move-cache.patch
> @@ -0,0 +1,152 @@
> [...]
> +--- a/packages/flutter_tools/bin/podhelper.rb
> ++++ b/packages/flutter_tools/bin/podhelper.rb
> +@@ -39,7 +39,7 @@ def flutter_additional_ios_build_settings(target)
> +
> +   # This podhelper script is at $FLUTTER_ROOT/packages/flutter_tools/bin.
> +   # Add search paths from $FLUTTER_ROOT/bin/cache/artifacts/engine.
> +-  artifacts_dir = File.join('..', '..', '..', '..', 'bin', 'cache', 'artifacts', 'engine')
> ++  artifacts_dir = File.join(ENV['HOME'], '.cache/flutter/artifacts/engine')

Does darwin use .cache directory in HOME for artifacts? Currently Flutter in nixpkgs only uses .cache for the lockfile and everything else is readonly in `<flutter>/bin/cache`
