From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang 32 bit with address sanitizer missing libclang_rt.lsan-i386.a
Date: Wed, 23 Nov 2022 03:22:45 +0000
Message-ID: <201199.c1324502551@nixpkgs.nixlore.dev>
In-Reply-To: <201199@nixpkgs.nixlore.dev>
References: <201199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201199#issuecomment-1324502551
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Argh, in fact I should have disabled the optimization first. With `clang -O0 -fsanitize=address -g a.c` it does work as expected:
```
$ ASAN_OPTIONS=detect_leaks=1 ./result/bin/a.out                                                                                                                                                             
=================================================================
==511906==ERROR: LeakSanitizer: detected memory leaks

Direct leak of 7 byte(s) in 1 object(s) allocated from:
    #0 0x4cf85f  (/nix/store/cjl6zbvw62q3vqz4pb59pf9fzfsvb676--/bin/a.out+0x4cf85f)
    #1 0x512fb8  (/nix/store/cjl6zbvw62q3vqz4pb59pf9fzfsvb676--/bin/a.out+0x512fb8)
    #2 0x7fed0b08e24d  (/nix/store/fz54faknl123dimzz6jsppw193lx2mip-glibc-2.35-163/lib/libc.so.6+0x2924d) (BuildId: a51f395ddf9cd82c373cb8ede4d2ad6bb2212ff8)

SUMMARY: AddressSanitizer: 7 byte(s) leaked in 1 allocation(s).
```

To maximize reproducibility I made a flake [here](https://gist.github.com/tobiasBora/0952c923d3cd892e41fbc3ef025ac020) (see readme for instructions).

@Mrogovp Is the bug related to the fact that clang **10** does not work, or is it fine to use clang 12/13/14… (on clang 11 we get an error when starting the binary)
