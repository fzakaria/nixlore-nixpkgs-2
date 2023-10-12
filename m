From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: enable more hardening options
Date: Thu, 12 Oct 2023 23:29:09 +0000
Message-ID: <260751.rc1357552252@nixpkgs.nixlore.dev>
In-Reply-To: <260751.rc1357312429@nixpkgs.nixlore.dev>
References: <260751@nixpkgs.nixlore.dev> <260751.rc1357312429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260751#discussion_r1357552252
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
> @@ -95,7 +95,7 @@ stdenv.mkDerivation {
>  
>    enableParallelBuilding = true;
>  
> -  hardeningEnable = [ "pie" ];
> +  hardeningEnable = [ "fortify" "stackprotector" "pie" "relro" "bindnow" ];

https://nixos.org/manual/nixpkgs/stable/#sec-hardening-flags-disabled-by-default `PIE` is already documented as disabled by default.

The rest of the hardening flags are enabled either because of https://github.com/NixOS/nixpkgs/blob/68b1fd2eb72fc6fd953e4727571d809cb3345261/pkgs/build-support/cc-wrapper/setup-hook.sh#L113-L115 or because `hardeningEnable` are added to `NIX_HARDENING_ENABLE = enabledHardeningOptions` in stdenv. `hardeningEnable` is additive.

https://github.com/NixOS/nixpkgs/pull/206490 is for making the option duplication unnecessary (if there are no drawbacks).
