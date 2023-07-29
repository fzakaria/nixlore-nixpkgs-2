From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: remove issue #56943 workarounds
Date: Sat, 29 Jul 2023 23:58:48 +0000
Message-ID: <215715.rc1278469153@nixpkgs.nixlore.dev>
In-Reply-To: <215715.rc1278463778@nixpkgs.nixlore.dev>
References: <215715@nixpkgs.nixlore.dev> <215715.rc1278463778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215715#discussion_r1278469153
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librsvg/default.nix b/pkgs/development/libraries/librsvg/default.nix
> @@ -114,10 +126,14 @@ stdenv.mkDerivation rec {
> [...]
> +    # the replacement is the native conditional
> +    substituteInPlace gdk-pixbuf-loader/Makefile \
> +      --replace 'RUN_QUERY_LOADER_TEST = false' 'RUN_QUERY_LOADER_TEST = test -z "$(DESTDIR)"' \
>    '';
>  
>    # Not generated when cross compiling.
> -  postInstall = lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
> +  postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) ''

Ah, thanks! I did a quick search but missed that. Sorry for the noise 😅
