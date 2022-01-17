From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_x265:_3.4_=E2=86=92_3.5?=
Date: Mon, 17 Jan 2022 09:23:55 +0000
Message-ID: <154347.rc785772767@nixpkgs.nixlore.dev>
In-Reply-To: <154347.patch.0242b8a5f3b3@nixpkgs.nixlore.dev>
References: <154347@nixpkgs.nixlore.dev> <154347.patch.0242b8a5f3b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154347#discussion_r785772767
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/x265/default.nix b/pkgs/development/libraries/x265/default.nix
> @@ -1,102 +1,131 @@
> [...]
> +  # (we are in x265_<version>/source/build)
> +  preBuild = lib.optionalString (multibitdepthSupport) ''
> +    cmake -S ../ -B ../build-10bits ${toString cmakeCommonFlags} ${toString cmakeStaticLibFlags}
> +    make -C ../build-10bits -j $NIX_BUILD_CORES
> +    cmake -S ../ -B ../build-12bits ${toString cmakeCommonFlags} ${toString cmakeStaticLibFlags} -DMAIN12=ON
> +    make -C ../build-12bits -j $NIX_BUILD_CORES
> +    ln -s ../build-10bits/libx265.a ./libx265-10.a
> +    ln -s ../build-12bits/libx265.a ./libx265-12.a

```suggestion
  preBuild = lib.optionalString multibitdepthSupport ''
    cmake -S ../ -B ../build-10bits ${toString cmakeCommonFlags} ${toString cmakeStaticLibFlags}
    make -C ../build-10bits -j $NIX_BUILD_CORES
    cmake -S ../ -B ../build-12bits ${toString cmakeCommonFlags} ${toString cmakeStaticLibFlags} -DMAIN12=ON
    make -C ../build-12bits -j $NIX_BUILD_CORES
    cp ../build-10bits/libx265.a ./libx265-10.a
    cp ../build-12bits/libx265.a ./libx265-12.a
```
symlinking from the build directory should be getten rewritten anyway.
