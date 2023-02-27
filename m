From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunshine: 0.16.0 -> 0.18.4
Date: Mon, 27 Feb 2023 02:55:40 +0000
Message-ID: <214799.c1445613127@nixpkgs.nixlore.dev>
In-Reply-To: <214799@nixpkgs.nixlore.dev>
References: <214799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214799#issuecomment-1445613127
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also getting this when building with `cudaSupport` (unrelated to `ffmpeg` issues):
>
> ```
> [100%] Linking CXX executable sunshine
> /nix/store/qmmd097h4rwh2pwgz9l9i0byxb0x8q8l-binutils-2.40/bin/ld: /nix/store/gbynim37y6dwdg9yjijd027diwf198ls-zeromq-4.3.4/lib/libzmq.so.5: undefined reference to `std::condition_variable::wait(std::unique_lock<std::mutex>&)@GLIBCXX_3.4.30'
> collect2: error: ld returned 1 exit status
> make[2]: *** [CMakeFiles/sunshine.dir/build.make:632: sunshine-0.18.2] Error 1
> make[1]: *** [CMakeFiles/Makefile2:137: CMakeFiles/sunshine.dir/all] Error 2
> make: *** [Makefile:156: all] Error 2
> ```
Believe this problem is related to the `gcc12` bump -- Sunshine dependencies are linked against different standard library than Sunshine because `nvcc` is still tied to `gcc11`.

Explicitly using `cudaPackages_12` with `gcc12` as below seems to work:
```
  sunshine = callPackage ../servers/sunshine {
    cudaPackages = cudaPackages_12 // { cudatoolkit = cudaPackages_12.cudatoolkit.override { gcc = gcc12; }; };
    ffmpeg_5-full = ffmpeg_5-full.override { nv-codec-headers = nv-codec-headers-11; };
    libcbs = callPackage ../servers/sunshine/libcbs.nix { };
  };
```
but not sure if this is symptomatic of another issue and while this bandaid works, it's not the proper solution. This issue also exists in the version in `master` currently since the `gcc12` bump -- not a specific issue with this PR.

Thinking this can be merged as-is -- `nvenc` should work again once #217044 is merged (and is also a problem with the version currently in `master`) -- nothing else to change here as far as I can tell. I will open a separate issue for `cudaPackages`/`gcc`.
