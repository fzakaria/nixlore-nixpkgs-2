From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.apple_sdk.frameworks: cleanup, add missing frameworks, fix dependency structure
Date: Fri, 09 Apr 2021 21:11:12 +0000
Message-ID: <118906.rc610906855@nixpkgs.nixlore.dev>
In-Reply-To: <118906.rc610836442@nixpkgs.nixlore.dev>
References: <118906@nixpkgs.nixlore.dev> <118906.rc610836442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118906#discussion_r610906855
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk/default.nix b/pkgs/os-specific/darwin/apple-sdk/default.nix
> @@ -178,24 +211,29 @@ let
> [...]
>      name = "apple-framework-${name}";
>      dontUnpack = true;
> +    nativeBuildInputs = [ print-reexports ];
>      installPhase = ''
>        mkdir -p $out/Library/Frameworks/
>        cp -r ${darwin-stubs}/System/Library/${lib.optionalString private "Private"}Frameworks/${name}.framework \
>          $out/Library/Frameworks
>        # NOTE there's no re-export checking here, this is probably wrong

Ooh, yikes! Good catch.
