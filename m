From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ppp: 2.4.9 -> 2.5.0
Date: Mon, 01 May 2023 15:39:26 +0000
Message-ID: <217132.c1529847124@nixpkgs.nixlore.dev>
In-Reply-To: <217132@nixpkgs.nixlore.dev>
References: <217132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217132#issuecomment-1529847124
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `networkmanager-fortisslvpn` patch applies but apparently doesn't suffice to fix the build.
```
  CC       src/nm_fortisslvpn_service-nm-fortisslvpn-service.o
src/nm-fortisslvpn-service.c:43:10: fatal error: nm-fortisslvpn-pppd-status.h: No such file or directory
   43 | #include "nm-fortisslvpn-pppd-status.h"
```
EDIT: this was a `fetchpatch` bug (not fixed by `fetchpatch2`), but after avoiding that it's still not that easy:
```
       > src/nm-fortisslvpn-pppd-plugin.c:441:35: error: missing binary operator before token "("
       >   441 | #if WITH_PPP_VERSION < PPP_VERSION(2,5,0)
```
