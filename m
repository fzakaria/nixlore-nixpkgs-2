From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kernel: Fix overriding
Date: Tue, 07 Dec 2021 20:52:17 +0000
Message-ID: <149455.rc764352946@nixpkgs.nixlore.dev>
In-Reply-To: <149455.patch.d47b1cc1b27b@nixpkgs.nixlore.dev>
References: <149455@nixpkgs.nixlore.dev> <149455.patch.d47b1cc1b27b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149455#discussion_r764352946
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -204,16 +204,10 @@ let
>      inherit commonStructuredConfig structuredExtraConfig extraMakeFlags isZen isHardened isLibre modDirVersion;
>      isXen = lib.warn "The isXen attribute is deprecated. All Nixpkgs kernels that support it now have Xen enabled." true;
>      passthru = kernel.passthru // (removeAttrs passthru [ "passthru" ]);
> -    tests = let
> -      overridableKernel = finalKernel // {
> -        override = args:
> -          lib.warn (
> -            "override is stubbed for NixOS kernel tests, not applying changes these arguments: "

But also, I don't know why this is done, there's no reasoning for it in the original PR
