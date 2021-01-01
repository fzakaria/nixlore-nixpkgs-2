From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] pulseaudio: fix build on darwin
Date: Fri, 01 Jan 2021 22:17:58 +0000
Message-ID: <108159.rc550813330@nixpkgs.nixlore.dev>
In-Reply-To: <108159.rc550802715@nixpkgs.nixlore.dev>
References: <108159@nixpkgs.nixlore.dev> <108159.rc550802715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108159#discussion_r550813330
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17523,9 +17523,11 @@ in
> [...]
>    };
>  
> -  pulseaudio = callPackage ../servers/pulseaudio {
> +  pulseaudio = callPackage ../servers/pulseaudio ({
>      inherit (darwin.apple_sdk.frameworks) CoreServices AudioUnit Cocoa;
> -  };
> +  } // stdenv.lib.optionalAttrs stdenv.isDarwin {
> +    autoreconfHook = buildPackages.autoreconfHook269;

Comment added. Agree, I don't see any reason this shouldn't work on macOS, so possibly an autoconf bug. I opened an issue with pulseaudio in case it's a problem with their macros: https://gitlab.freedesktop.org/pulseaudio/pulseaudio/-/issues/1084
