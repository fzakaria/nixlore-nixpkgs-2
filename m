From: "enderger" <enderger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minetest: 5.5.1 -> 5.6.0
Date: Fri, 12 Aug 2022 01:08:21 +0000
Message-ID: <186160.c1212635918@nixpkgs.nixlore.dev>
In-Reply-To: <186160@nixpkgs.nixlore.dev>
References: <186160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186160#issuecomment-1212635918
X-GitHub-Login: enderger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> failure on darwin intel
> 
> ```
> CMake Error at /nix/store/j41rvaxw9c3m8ics8pwhsr4ih525f821-cmake-3.23.2/share/cmake-3.23/Modules/BundleUtilities.cmake:458 (message):
>   otool -l failed: 1
> 
>   error:
>   /nix/store/nq7dispfy6jj8m56963b5w990djs431y-cctools-binutils-darwin-949.0.1/bin/otool:
>   can't open file: /usr/lib/libSystem.B.dylib (No such file or directory)
> 
> Call Stack (most recent call first):
>   /nix/store/j41rvaxw9c3m8ics8pwhsr4ih525f821-cmake-3.23.2/share/cmake-3.23/Modules/BundleUtilities.cmake:527 (get_item_rpaths)
>   /nix/store/j41rvaxw9c3m8ics8pwhsr4ih525f821-cmake-3.23.2/share/cmake-3.23/Modules/BundleUtilities.cmake:649 (set_bundle_key_values)
>   /nix/store/j41rvaxw9c3m8ics8pwhsr4ih525f821-cmake-3.23.2/share/cmake-3.23/Modules/BundleUtilities.cmake:934 (get_bundle_keys)
>   src/cmake_install.cmake:54 (fixup_bundle)
>   cmake_install.cmake:98 (include)
> ```

Looks like that's a sandboxing issue AFAIK, `libSystem` is proprietary and contains the system's `libc`.
