From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass*: build with Go with CL417615
Date: Mon, 25 Jul 2022 07:26:48 +0000
Message-ID: <182784.rc928549725@nixpkgs.nixlore.dev>
In-Reply-To: <182784.patch.88415923b578@nixpkgs.nixlore.dev>
References: <182784@nixpkgs.nixlore.dev> <182784.patch.88415923b578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182784#discussion_r928549725
X-GitHub-Login: Mic92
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

Would it not be easier to just build with go 1.17 rather than building a complete go compiler for one program?

**Update** Just read about @zowoq suggestion to fix go instead, which sounds better. So I would do:

1. Build gopass with go 1.17
2. Fix go in staging
3. Cherry pick and revert the go 1.17 patch on staging
