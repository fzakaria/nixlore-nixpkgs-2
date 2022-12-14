From: "actionshrimp" <actionshrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsMacport: build fails on aarch64-darwin
Date: Wed, 14 Dec 2022 10:56:13 +0000
Message-ID: <127902.c1350920024@nixpkgs.nixlore.dev>
In-Reply-To: <127902@nixpkgs.nixlore.dev>
References: <127902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127902#issuecomment-1350920024
X-GitHub-Login: actionshrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@divanorama 's patch is working great for me here for *terminal* emacs (launched from `./result/bin/emacs`) - performance seems better than the regular `emacs` package for general usage (although not much of a boost for `magit` which I was hoping for).

Trying to launch gui emacs gives:

```
$ ./result/Applications/Emacs.app/Contents/MacOS/Emacs
Fatal error 11: Segmentation fault
Backtrace:
0   Emacs                               0x00000001042d7bd4 deliver_thread_signal + 56
1   Emacs                               0x00000001042d628c seed_random + 0
2   Emacs                               0x00000001042d7c58 handle_sigsegv + 64
3   libsystem_platform.dylib            0x000000018ac202a4 _sigtramp + 56
4   libobjc.A.dylib                     0x000000018a88c168 _ZN19AutoreleasePoolPage12releaseUntilEPP11objc_object + 196
5   libobjc.A.dylib                     0x000000018a888870 objc_autoreleasePoolPop + 256
6   Emacs                               0x000000010440d6d0 mac_gui_loop + 100
7   Emacs                               0x000000010440d5f4 main + 1136
8   dyld                                0x000000018a8c7e50 start + 2544
zsh: segmentation fault  ./result/Applications/Emacs.app/Contents/MacOS/Emacs
```
