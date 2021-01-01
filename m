From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] pulseaudio: fix build on darwin
Date: Fri, 01 Jan 2021 21:52:33 +0000
Message-ID: <108159.rc550811037@nixpkgs.nixlore.dev>
In-Reply-To: <108159.rc550802715@nixpkgs.nixlore.dev>
References: <108159@nixpkgs.nixlore.dev> <108159.rc550802715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108159#discussion_r550811037
X-GitHub-Login: flokli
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

Yeah, maybe just add a

> with default autoreconfHook fails on darwin with "configure: error: *** Compiler does not support -std=gnu11" 

comment?
