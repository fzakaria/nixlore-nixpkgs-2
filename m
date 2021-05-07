From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: C compiler doesn't find xmmintrin.h on aarch64 when compiling haskellPackages.crc32c
Date: Fri, 07 May 2021 12:36:49 +0000
Message-ID: <122014.c834338571@nixpkgs.nixlore.dev>
In-Reply-To: <122014@nixpkgs.nixlore.dev>
References: <122014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122014#issuecomment-834338571
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh yes, I think I see the problem. If I'm correct, this is an upstream bug. I suspect if you patch the Cabal file from this [starting at line 58](https://github.com/leptonyu/crc32c/blob/0e9e5559553b5cae8d71e0bec4fd8bc22a86f2c1/crc32c.cabal#L58):

```
    if arch(arm)
      cc-options: -std=c++11 -D__HAVE_SSE42=0 -D__HAVE_ARM64_CRC32C=1
    else
      cc-options: -std=c++11 -D__HAVE_SSE42=0 -D__HAVE_ARM64_CRC32C=0
```

to this:

```
    if arch(arm)
      cc-options: -std=c++11 -D__HAVE_SSE42=0 -D__HAVE_ARM64_CRC32C=1 -D__HAVE_MM_PREFETCH=0
    else
      cc-options: -std=c++11 -D__HAVE_SSE42=0 -D__HAVE_ARM64_CRC32C=0 -D__HAVE_MM_PREFETCH=0
```

that will fix this particular issue.
