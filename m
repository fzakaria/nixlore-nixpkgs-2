From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass*: build with Go with CL417615
Date: Mon, 25 Jul 2022 07:28:42 +0000
Message-ID: <182784.rc928551374@nixpkgs.nixlore.dev>
In-Reply-To: <182784.rc928549725@nixpkgs.nixlore.dev>
References: <182784@nixpkgs.nixlore.dev> <182784.rc928549725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182784#discussion_r928551374
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2601,15 +2601,47 @@ with pkgs;
> [...]
> +    buildGoModule = __buildGo1183Module;
> +  };
>  
> -  gopass-summon-provider = callPackage ../tools/security/gopass/summon.nix { };
> +  # go 1.18 requires a newer Apple SDK to be build. See commit message for more details.
> +  __buildGo1183Module = darwin.apple_sdk_11_0.callPackage ../development/go-modules/generic {
> +    go = buildPackages.go_1_18.overrideAttrs (_: rec {
> +      version = "1.18.3";

I think gopass needs go 1.18, due to the use of generics.

With the strategy from https://github.com/NixOS/nixpkgs/pull/182784#issuecomment-1193659652, we'll end up shipping the fix in go 1.18 in general, before 1.18.5 is released.
