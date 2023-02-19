From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunshine: 0.16.0 -> 0.18.4
Date: Sun, 19 Feb 2023 18:26:46 +0000
Message-ID: <214799.c1436059339@nixpkgs.nixlore.dev>
In-Reply-To: <214799@nixpkgs.nixlore.dev>
References: <214799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214799#issuecomment-1436059339
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@QuantMint likely -- unfortunately rebasing introduced a few other issues, including impacts described in https://github.com/NixOS/nixpkgs/pull/217044 making `nvenc` unavailable. Also getting this when building with `cudaSupport` (unrelated to `ffmpeg` issues):
```
[100%] Linking CXX executable sunshine
/nix/store/qmmd097h4rwh2pwgz9l9i0byxb0x8q8l-binutils-2.40/bin/ld: /nix/store/gbynim37y6dwdg9yjijd027diwf198ls-zeromq-4.3.4/lib/libzmq.so.5: undefined reference to `std::condition_variable::wait(std::unique_lock<std::mutex>&)@GLIBCXX_3.4.30'
collect2: error: ld returned 1 exit status
make[2]: *** [CMakeFiles/sunshine.dir/build.make:632: sunshine-0.18.2] Error 1
make[1]: *** [CMakeFiles/Makefile2:137: CMakeFiles/sunshine.dir/all] Error 2
make: *** [Makefile:156: all] Error 2
```
Will wait for https://github.com/NixOS/nixpkgs/pull/217044 to be merged and then push the rebase.

I did test the current branch with Wayland on my system and it seemed to work fine (although needed root compared to running as a user in Xorg), but I am using NVIDIA not AMD FWIW.
