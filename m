From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libomxil-bellagio: Fix -Wstringop-truncation error
Date: Fri, 17 Mar 2023 02:04:53 +0000
Message-ID: <218627.c1473006371@nixpkgs.nixlore.dev>
In-Reply-To: <218627@nixpkgs.nixlore.dev>
References: <218627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218627#issuecomment-1473006371
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happens on native riscv64 as well
```
gcc -DHAVE_CONFIG_H -I. -I..    -DOMXILCOMPONENTSPATH=\"/nix/store/31dw2698xkdahh0afj0y8m2axkh9f7dh-libomxil-bellagio-0.9.3/lib/bellagio/\" -I../include -Wall -Werror -DCONFIG_DEBUG_LEVEL=0 >
In file included from /nix/store/1d972flg91c7xq21027nvkx2x05ga89b-glibc-2.35-224-dev/include/string.h:535,
                 from omxregister.c:42:
In function 'strncpy',
    inlined from 'showComponentsList' at omxregister.c:110:3,
    inlined from 'main' at omxregister.c:463:9:
/nix/store/1d972flg91c7xq21027nvkx2x05ga89b-glibc-2.35-224-dev/include/bits/string_fortified.h:95:10: error: '__builtin_strncpy' destination unchanged after copying no bytes [-Werror=stringo>
   95 |   return __builtin___strncpy_chk (__dest, __src, __len,
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   96 |                                   __glibc_objsize (__dest));
      |                                   ~~~~~~~~~~~~~~~~~~~~~~~~~
cc1: all warnings being treated as errors
```
For reference: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1028978
