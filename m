From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: Implement cmdline-tools and patcher
Date: Tue, 10 Jan 2023 23:16:59 +0000
Message-ID: <208793.rc1066435900@nixpkgs.nixlore.dev>
In-Reply-To: <208793.rc1065854383@nixpkgs.nixlore.dev>
References: <208793@nixpkgs.nixlore.dev> <208793.rc1065854383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208793#discussion_r1066435900
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/tools.nix b/pkgs/development/mobile/androidenv/tools.nix
> @@ -1,26 +1,42 @@
> [...]
> +
> +    # Wrap monitor script
> +    wrapProgram $PWD/monitor \
> +      --prefix PATH : ${pkgs.jdk8}/bin \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ pkgs.xorg.libX11 pkgs.xorg.libXtst ]}
> +
> +    # Patch all script shebangs
> +    patchShebangs .

First of all I have to mention that `tools` is obsolete so I didn't change its code. I just copied the entire file from `tools/26.nix` to here. Second this is its structure:

```
dr-xr-xr-x 1 root root    216 Dec 31  1969 .
dr-xr-xr-x 1 root root     68 Dec 31  1969 ..
-r-xr-xr-x 1 root root   1313 Dec 31  1969 .monitor-wrapped
-r--r--r-- 1 root root 829319 Dec 31  1969 NOTICE.txt
-r-xr-xr-x 1 root root   4909 Dec 31  1969 android
dr-xr-xr-x 1 root root    420 Dec 31  1969 bin
-r-xr-xr-x 1 root root 629936 Dec 31  1969 emulator
-r-xr-xr-x 1 root root 414688 Dec 31  1969 emulator-check
dr-xr-xr-x 1 root root   3478 Dec 31  1969 lib
-r-xr-xr-x 1 root root  12191 Dec 31  1969 mksdcard
-r-xr-xr-x 1 root root   1159 Dec 31  1969 monitor
dr-xr-xr-x 1 root root    216 Dec 31  1969 proguard
-r--r--r-- 1 root root    138 Dec 31  1969 source.properties
dr-xr-xr-x 1 root root    222 Dec 31  1969 support
```
As you can see executables are all over the place so it looks like `patchShebangs .` is correct.
