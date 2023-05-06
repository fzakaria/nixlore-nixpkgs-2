From: "theduke" <theduke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse: 22.8.5.29 -> 23.3.1.2823
Date: Sat, 06 May 2023 05:51:15 +0000
Message-ID: <227520.c1537059776@nixpkgs.nixlore.dev>
In-Reply-To: <227520@nixpkgs.nixlore.dev>
References: <227520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227520#issuecomment-1537059776
X-GitHub-Login: theduke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the hash and added llvm15 and yasm dependencies. 

Getting quite a bit further now, but the build is failing with:

```
FAILED: base/glibc-compatibility/CMakeFiles/glibc-compatibility.dir/glibc-compatibility.c.o
/nix/store/669lrl7j7g4315xv247s8vm7flp0wwxb-clang-wrapper-15.0.7/bin/clang --target=x86_64-linux-gnu --sysroot=/build/source/cmake/linux/../../contrib/sysroot/linux-x>
/build/source/base/glibc-compatibility/glibc-compatibility.c:167:21: error: attribute declaration must precede definition [-Werror,-Wignored-attributes]
void __attribute__((__weak__)) explicit_bzero(void * buf, size_t len)
                    ^
/nix/store/bhhb91angi23wsr42apz1in1n9b9ilg3-glibc-2.37-8-dev/include/bits/string_fortified.h:70:8: note: previous definition is here
__NTH (explicit_bzero (void *__dest, size_t __len))
       ^
```
