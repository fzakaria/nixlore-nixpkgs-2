From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] UEFI cross: don't overthink it
Date: Thu, 27 Apr 2023 11:06:15 +0000
Message-ID: <228374.rc1178991966@nixpkgs.nixlore.dev>
In-Reply-To: <228374.rc1178955319@nixpkgs.nixlore.dev>
References: <228374@nixpkgs.nixlore.dev> <228374.rc1178955319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228374#discussion_r1178991966
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -221,6 +221,32 @@ rec {
> [...]
>  
> +  #
> +  # UEFI
> +  #
> +
> +  # See: https://github.com/rust-lang/rust/pull/56769/files#r241916113
> +  i686-uefi = {
> +    system = "x86_64-windows";

> config.sub won't recognise this either, but that's because GNU doesn't support the MSVC ABI, so there's no correct triple to use here.

`config.sub` recognizes `x86_64-w64-mingw32` just fine:

```
$ /nix/store/166jql18s3x9sbzwd6bls0k9v9dbra02-gnu-config-2021-01-25/config.sub x86_64-w64-mingw32
x86_64-w64-mingw32
```

It is the correct triple [and has been used by EFI hackers](https://wiki.osdev.org/UEFI_App_Bare_Bones#Prerequisites) since [long before](https://binutils.sourceware.narkive.com/9ldS6K7n/linking-efi-applications-with-x86-64-pc-mingw32-ld) clang could target EFI.
