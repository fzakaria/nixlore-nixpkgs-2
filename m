From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: fix dynamic linker for powerpc64 big-endian
Date: Mon, 11 Sep 2023 11:56:19 +0000
Message-ID: <247682.rc1321433082@nixpkgs.nixlore.dev>
In-Reply-To: <247682.rc1314291661@nixpkgs.nixlore.dev>
References: <247682@nixpkgs.nixlore.dev> <247682.rc1314291661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247682#discussion_r1321433082
X-GitHub-Login: minijackson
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

Great catch, thanks a lot! Should be fixed now.
