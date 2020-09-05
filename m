From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeimage: Unbundle dependencies, fix aarch64 support, and other fixes
Date: Sat, 05 Sep 2020 12:40:18 +0000
Message-ID: <92708.rc483947487@nixpkgs.nixlore.dev>
In-Reply-To: <92708.rc475210187@nixpkgs.nixlore.dev>
References: <92708@nixpkgs.nixlore.dev> <92708.rc475210187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92708#discussion_r483947487
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/freeimage/default.nix b/pkgs/development/libraries/freeimage/default.nix
> @@ -33,6 +64,19 @@ stdenv.mkDerivation {
> [...]
> +    > Source/FreeImage/PluginG3.cpp
> +    > Source/FreeImageToolkit/JPEGTransform.cpp
> +  '';
> +
> +  preBuild = ''
> +    makeFlagsArray+=(CFLAGS="$(pkg-config --cflags libjxr)" LDFLAGS="$(pkg-config --libs libjxr)")
> +    sh gensrclist.sh
> +  '' + (if !stdenv.isDarwin then ''

I am not sure, I forgot.
