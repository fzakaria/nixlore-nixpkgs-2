From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.apple_sdk.frameworks: cleanup, add missing frameworks, fix dependency structure
Date: Fri, 09 Apr 2021 18:41:42 +0000
Message-ID: <118906.rc610836442@nixpkgs.nixlore.dev>
In-Reply-To: <118906.patch.0a729b1b371e@nixpkgs.nixlore.dev>
References: <118906@nixpkgs.nixlore.dev> <118906.patch.0a729b1b371e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118906#discussion_r610836442
X-GitHub-Login: toonn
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

This looks like a stray comment you probably want to remove to avoid confusion. Checking re-exports *is* what you're adding, right?

I'm not familiar with the way frameworks are handled yet tbh, so I can't really provide a useful review. Maybe @thefloweringash, because they recently introduced the tbd stubs?

Your rationale does sound solid and none of the changes strike me as peculiar though, fwiw.
