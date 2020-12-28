From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash-completion: can't be unpacked/built on macOS because of filenames
Date: Mon, 28 Dec 2020 00:10:08 +0000
Message-ID: <107768.c751532404@nixpkgs.nixlore.dev>
In-Reply-To: <107768@nixpkgs.nixlore.dev>
References: <107768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107768#issuecomment-751532404
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see a segfault when trying this
```
$ nix-prefetch-url --unpack https://github.com/scop/bash-completion/archive/2.11.zip
unpacking...
warning: Pathname cannot be converted from UTF-8 to current locale.
[0.8 MiB DL]Segmentation fault: 11
```
Here's the most-relevant-looking fraction of the crash report:
```
Process:               nix [34669]
Path:                  /Volumes/VOLUME/*/nix
Identifier:            nix
Version:               ???
Code Type:             X86-64 (Native)
Parent Process:        bash [60130]
Responsible:           Terminal [59886]
User ID:               501

Date/Time:             2020-12-27 17:48:58.220 -0600
OS Version:            Mac OS X 10.15.7 (19H2)
Report Version:        12
Bridge OS Version:     4.6 (17P6610)
...
System Integrity Protection: enabled

Crashed Thread:        0  Dispatch queue: com.apple.main-thread

Exception Type:        EXC_BAD_ACCESS (SIGSEGV)
Exception Codes:       KERN_INVALID_ADDRESS at 0x0000000000000000
Exception Note:        EXC_CORPSE_NOTIFY

Termination Signal:    Segmentation fault: 11
Termination Reason:    Namespace SIGNAL, Code 0xb
Terminating Process:   exc handler [34669]

VM Regions Near 0:
--> 
    __TEXT                 000000010989e000-0000000109a4f000 [ 1732K] r-x/r-x SM=COW  /Volumes/VOLUME/*

Thread 0 Crashed:: Dispatch queue: com.apple.main-thread
0   libsystem_platform.dylib      	0x00007fff6ea67e52 _platform_strlen + 18
1   libc++.1.0.dylib              	0x000000010a635635 std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> >::append(char const*) + 21
2   libnixutil.dylib              	0x000000010a503c82 nix::extract_archive(nix::TarArchive&, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > const&) + 530
3   libnixutil.dylib              	0x000000010a503e8f nix::unpackTarfile(std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > const&, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > const&) + 159
4   nix-prefetch-url              	0x000000010990dc26 main_nix_prefetch_url(int, char**) + 5142
5   nix-prefetch-url              	0x0000000109996c11 nix::mainWrapped(int, char**) + 833
6   libnixmain.dylib              	0x000000010a08c6b9 nix::handleExceptions(std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > const&, std::__1::function<void ()>) + 425
7   nix-prefetch-url              	0x0000000109999b7f main + 223
8   libdyld.dylib                 	0x00007fff6e871cc9 start + 1
```
