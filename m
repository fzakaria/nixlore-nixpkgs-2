From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: fix dynamic linker for powerpc64 big-endian
Date: Sun, 03 Sep 2023 17:23:12 +0000
Message-ID: <247682.rc1314291661@nixpkgs.nixlore.dev>
In-Reply-To: <247682.patch.5581c0677cb7@nixpkgs.nixlore.dev>
References: <247682@nixpkgs.nixlore.dev> <247682.patch.5581c0677cb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247682#discussion_r1314291661
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -80,7 +80,7 @@ let
>      else if targetPlatform.libc == "nblibc"           then "${sharedLibraryLoader}/libexec/ld.elf_so"
>      else if targetPlatform.system == "i686-linux"     then "${sharedLibraryLoader}/lib/ld-linux.so.2"
>      else if targetPlatform.system == "x86_64-linux"   then "${sharedLibraryLoader}/lib/ld-linux-x86-64.so.2"
> -    else if targetPlatform.system == "powerpc64le-linux" then "${sharedLibraryLoader}/lib/ld64.so.2"
> +    else if targetPlatform.isPower64                  then "${sharedLibraryLoader}/lib/ld64.so.2"

`ld64.so.2` is the linker for ELFv2 ABI only, ELFv1 (which still seems in use on big-endian powerpc64) uses `ld64.so.1`. So if anything, this would seem more correct to me:

```suggestion
    else if (targetPlatform.isPower64 && targetPlatform.isAbiElfv2) then "${sharedLibraryLoader}/lib/ld64.so.2"
```

But the `isAbiElfv2` inspection doesn't match our default `powerpc64le-linux`'s config because we don't explicitly dictate `elfv2` there (we default to it on big-endian). So that would break powerpc64le.

I think using a wildcard + explanation would work here, seems to behave fine in my (slow) testing:
```suggestion
    # ELFv1 (.1) or ELFv2 (.2) ABI
    else if targetPlatform.isPower64                  then "${sharedLibraryLoader}/lib/ld64.so.*"
```
