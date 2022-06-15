From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xxHash: Build with cmake and allow all platforms
Date: Wed, 15 Jun 2022 12:02:05 +0000
Message-ID: <163279.c1156384190@nixpkgs.nixlore.dev>
In-Reply-To: <163279@nixpkgs.nixlore.dev>
References: <163279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163279#issuecomment-1156384190
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's not just tdesktop - the pkg-config file generated is wrong.

```
❯ cat /nix/store/ccrsz49nn1f7d7hr1vbq286zvdmmw3g1-xxHash-0.8.1/lib/pkgconfig/libxxhash.pc 
#   xxHash - Extremely fast hash algorithm
#   Copyright (C) 2012-2020, Yann Collet, Facebook
#   BSD 2-Clause License (https://www.opensource.org/licenses/bsd-license.php)

prefix=/nix/store/ccrsz49nn1f7d7hr1vbq286zvdmmw3g1-xxHash-0.8.1
exec_prefix=${prefix}
includedir=${prefix}//nix/store/ccrsz49nn1f7d7hr1vbq286zvdmmw3g1-xxHash-0.8.1/include
libdir=${exec_prefix}//nix/store/ccrsz49nn1f7d7hr1vbq286zvdmmw3g1-xxHash-0.8.1/lib

Name: xxhash
Description: extremely fast hash algorithm
URL: http://www.xxhash.com/
Version: 0.8.1
Libs: -L${libdir} -lxxhash
Cflags: -I${includedir}
```
