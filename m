From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flutter: add darwin support
Date: Fri, 13 Jan 2023 13:10:38 +0000
Message-ID: <210067.rc1069429798@nixpkgs.nixlore.dev>
In-Reply-To: <210067@nixpkgs.nixlore.dev>
References: <210067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210067#discussion_r1069429798
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/patches/flutter3/move-cache-darwin.patch b/pkgs/development/compilers/flutter/patches/flutter3/move-cache-darwin.patch
> @@ -0,0 +1,212 @@
> [...]
> +index 54238860d5..249ea8c087 100644
> +--- a/packages/flutter_tools/bin/podhelper.rb
> ++++ b/packages/flutter_tools/bin/podhelper.rb
> +@@ -38,7 +38,7 @@ def flutter_additional_ios_build_settings(target)
> + 
> +   # This podhelper script is at $FLUTTER_ROOT/packages/flutter_tools/bin.
> +   # Add search paths from $FLUTTER_ROOT/bin/cache/artifacts/engine.
> +-  artifacts_dir = File.join('..', '..', '..', '..', 'bin', 'cache', 'artifacts', 'engine')

I would like the patch to be made unconditional, i.e. also apply the darwin patch on Linux, since these parts seem perfectly reasonable. Maybe @thiagokokada could take a look?
