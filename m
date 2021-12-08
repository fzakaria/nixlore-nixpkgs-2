From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kernel: Fix overriding
Date: Wed, 08 Dec 2021 19:58:59 +0000
Message-ID: <149455.rc765203174@nixpkgs.nixlore.dev>
In-Reply-To: <149455.rc764352946@nixpkgs.nixlore.dev>
References: <149455@nixpkgs.nixlore.dev> <149455.rc764352946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149455#discussion_r765203174
X-GitHub-Login: Atemu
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

https://github.com/NixOS/nixpkgs/pull/121518/files#r663978966

Will take a look tomorrow.
