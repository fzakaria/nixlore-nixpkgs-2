From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uasm: fix compilation on darwin; _7zz: cross-compilation fixes
Date: Tue, 19 Apr 2022 08:41:41 +0000
Message-ID: <169232.rc852762998@nixpkgs.nixlore.dev>
In-Reply-To: <169232.rc852733732@nixpkgs.nixlore.dev>
References: <169232@nixpkgs.nixlore.dev> <169232.rc852733732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169232#discussion_r852762998
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/7zz/default.nix b/pkgs/tools/archivers/7zz/default.nix
> @@ -50,6 +54,10 @@ stdenv.mkDerivation rec {
>    sourceRoot = "CPP/7zip/Bundles/Alone2";
>  
>    makeFlags =
> +    [
> +      "CC=${stdenv.cc.targetPrefix}cc"

Looks like it's just for prefix

```
λ rg CROSS_COMPILE ../../..
../../../7zip/var_clang.mak
6:CROSS_COMPILE=
9:CC=$(CROSS_COMPILE)clang
10:CXX=$(CROSS_COMPILE)clang++

../../../7zip/var_clang_x64.mak
6:CROSS_COMPILE=
9:CC=$(CROSS_COMPILE)clang
10:CXX=$(CROSS_COMPILE)clang++

../../../7zip/var_clang_arm64.mak
6:CROSS_COMPILE=
9:CC=$(CROSS_COMPILE)clang
10:CXX=$(CROSS_COMPILE)clang++

../../../7zip/var_clang_x86.mak
6:CROSS_COMPILE=
9:CC=$(CROSS_COMPILE)clang
10:CXX=$(CROSS_COMPILE)clang++

../../../7zip/var_gcc_x64.mak
6:CROSS_COMPILE=
9:CC=$(CROSS_COMPILE)gcc
10:CXX=$(CROSS_COMPILE)g++

../../../7zip/var_mac_arm64.mak
6:CROSS_COMPILE=
9:CC=$(CROSS_COMPILE)clang
10:CXX=$(CROSS_COMPILE)clang++

../../../7zip/var_gcc_x86.mak
6:CROSS_COMPILE=
9:CC=$(CROSS_COMPILE)gcc
10:CXX=$(CROSS_COMPILE)g++

../../../7zip/var_mac_x64.mak
6:CROSS_COMPILE=
9:CC=$(CROSS_COMPILE)clang
10:CXX=$(CROSS_COMPILE)clang++

../../../7zip/var_gcc.mak
6:CROSS_COMPILE=
9:CC=$(CROSS_COMPILE)gcc
10:CXX=$(CROSS_COMPILE)g++

../../../7zip/var_gcc_arm64.mak
6:CROSS_COMPILE=
9:CC=$(CROSS_COMPILE)gcc
10:CXX=$(CROSS_COMPILE)g++
```

---

Is there a reason `"CC=${stdenv.cc.targetPrefix}cc"` etc isn't just default stdenv behavior in nixpkgs if it's used so often?
