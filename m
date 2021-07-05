From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kernel/generic: add kernelTests automatically
Date: Mon, 05 Jul 2021 14:37:21 +0000
Message-ID: <121518.rc663978966@nixpkgs.nixlore.dev>
In-Reply-To: <121518.patch.0a43b6d5e9cb@nixpkgs.nixlore.dev>
References: <121518@nixpkgs.nixlore.dev> <121518.patch.0a43b6d5e9cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121518#discussion_r663978966
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -184,7 +185,16 @@ let
> [...]
> +    tests = let
> +      overridableKernel = finalKernel // {
> +        override = args:
> +          lib.warn (
> +            "override is stubbed for NixOS kernel tests, not applying changes these arguments: "
> +            + toString (lib.attrNames (if lib.isAttrs args then args else args {}))
> +          ) overridableKernel;
> +      };

For some strange reason, the kernel in here does not have .override or .overrideDerivation, only .overrideAttrs.
