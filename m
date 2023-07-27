From: "seanybaggins" <seanybaggins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetype: makeWrapper doesn't cross compile to windows
Date: Thu, 27 Jul 2023 17:27:14 +0000
Message-ID: <245615.c1654073933@nixpkgs.nixlore.dev>
In-Reply-To: <245615@nixpkgs.nixlore.dev>
References: <245615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245615#issuecomment-1654073933
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I tried to build this for mingwW64 and I get an error for pkg-config.
```text
gslice.c: In function 'smc_notify_free':
gslice.c:1506:24: error: format '%u' expects argument of type 'unsigned int', but argument 4 has type 'size_t' {aka 'long long unsigned int'} [-Werror=format=]
 1506 |       fprintf (stderr, "GSlice: MemChecker: attempt to release non-allocated block: %p size=%" G_GSIZE_FORMAT "\n", pointer, size);
      |                        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~                               ~~~~
      |                                                                                                                              |
      |                                                                                                                              size_t {aka long long unsigned int}
In file included from gslice.c:22:
glibconfig.h:62:28: note: format string is defined here
   62 | #define G_GSIZE_FORMAT "I64u"
gslice.c:1511:24: error: format '%u' expects argument of type 'unsigned int', but argument 4 has type 'SmcVType' {aka 'long long unsigned int'} [-Werror=format=]
 1511 |       fprintf (stderr, "GSlice: MemChecker: attempt to release block with invalid size: %p size=%" G_GSIZE_FORMAT " invalid-size=%" G_GSIZE_FORMAT "\n", pointer, real_size, size);
      |                        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~                                                                ~~~~~~~~~
      |                                                                                                                                                                   |
      |                                                                                                                                                                   SmcVType {aka long lo>
glibconfig.h:62:28: note: format string is defined here
   62 | #define G_GSIZE_FORMAT "I64u"
gslice.c:1511:24: error: format '%u' expects argument of type 'unsigned int', but argument 5 has type 'size_t' {aka 'long long unsigned int'} [-Werror=format=]
 1511 |       fprintf (stderr, "GSlice: MemChecker: attempt to release block with invalid size: %p size=%" G_GSIZE_FORMAT " invalid-size=%" G_GSIZE_FORMAT "\n", pointer, real_size, size);
      |                        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~                                                                           ~~~~
      |                                                                                                                                                                              |
      |                                                                                                                                                                              size_t {ak>
glibconfig.h:62:28: note: format string is defined here
   62 | #define G_GSIZE_FORMAT "I64u"
gslice.c:1516:24: error: format '%u' expects argument of type 'unsigned int', but argument 4 has type 'size_t' {aka 'long long unsigned int'} [-Werror=format=]
 1516 |       fprintf (stderr, "GSlice: MemChecker: attempt to release non-allocated block: %p size=%" G_GSIZE_FORMAT "\n", pointer, size);
      |                        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~                               ~~~~
      |                                                                                                                              |
      |                                                                                                                              size_t {aka long long unsigned int}

```
