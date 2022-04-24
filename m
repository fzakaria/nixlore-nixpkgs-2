From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.rapidfuzz: 2.0.8 -> 2.0.11
Date: Sun, 24 Apr 2022 14:52:58 +0000
Message-ID: <170017.c1107856992@nixpkgs.nixlore.dev>
In-Reply-To: <170017@nixpkgs.nixlore.dev>
References: <170017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170017#issuecomment-1107856992
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Except on aarch64-darwin the build of `taskflow` appears to be trying to use x86 intrinsics:

```
In file included from In file included from /nix/store/nwfcj1p4l74krm4n6szrb0c534p4ai2s-clang-wrapper-11.1.0/resource-root/include/immintrin.h/tmp/nix-build-taskflow-3.3.0.drv-0/source/taskflow/core/../utility/os.hpp::15126:
:
/nix/store/1r3mrri4afdhshaibaamb3rafvy4ngv9-libcxx-11.1.0-dev/include/c++/v1/math.h/nix/store/nwfcj1p4l74krm4n6szrb0c534p4ai2s-clang-wrapper-11.1.0/resource-root/include/mmintrin.h::64933::125:/nix/store/1r3mrri4afdhshaibaamb3rafvy4ngv9-libcxx->
'__builtin_isless' declared here
    return isless(__lcpp_x, __lcpp_y);
           ^    __builtin_ia32_emms();
In file included from /nix/store/nwfcj1p4l74krm4n6szrb0c534p4ai2s-clang-wrapper-11.1.0/resource-root/include/immintrin.h    ^:
15:
/nix/store/nwfcj1p4l74krm4n6szrb0c534p4ai2s-clang-wrapper-11.1.0/resource-root/include/mmintrin.h:33:5: fatal error: use of undeclared identifier '__builtin_ia32_emms'; did you mean '__builtin_isless'?
/nix/store/1r3mrri4afdhshaibaamb3rafvy4ngv9-libcxx-11.1.0-dev/include/c++/v1/math.h:649:In file included from 12:: /tmp/nix-build-taskflow-3.3.0.drv-0/source/examples/subflow.cpp :note: '__builtin_isless' declared here
```
