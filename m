From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: use libiconv on Darwin
Date: Tue, 14 Sep 2021 21:18:01 +0000
Message-ID: <137870.c919520064@nixpkgs.nixlore.dev>
In-Reply-To: <137870@nixpkgs.nixlore.dev>
References: <137870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137870#issuecomment-919520064
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to reproduce your `lxml`-building and getting downstream packages themselves wanting iconv... e.g.
```
 /nix/store/mbqgykviliwg19bfajsz79bfbg344mlq-libxml2-2.9.12-dev/include/libxml2/libxml/encoding.h:28:10: fatal error: 'iconv.h' file not found
#include <iconv.h>
         ^~~~~~~~~
1 error generated.
```
When trying to build `libxslt`.
