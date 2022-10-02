From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flac: build with cmake, fixes cross compilation
Date: Sun, 02 Oct 2022 22:26:20 +0000
Message-ID: <193886.c1264746847@nixpkgs.nixlore.dev>
In-Reply-To: <193886@nixpkgs.nixlore.dev>
References: <193886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193886#issuecomment-1264746847
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch!

According to the project documentation, autotools and cmake should be equivalent:
https://github.com/xiph/flac/blob/master/README.md?plain=1#L87

The autotools used following configuration:
```
  Configuration summary :

    FLAC version : ............................ 1.4.1

    Host CPU : ................................ x86_64
    Host Vendor : ............................. pc
    Host OS : ................................. linux-gnu


    Compiler is GCC : ......................... yes
    GCC version : ............................. 11.3.0
    Compiler is Clang : ....................... no
    SSE optimizations : ....................... yes
    Neon optimizations : ...................... no
    Asm optimizations : ....................... yes
    Ogg/FLAC support : ........................ yes
    Stack protector  : ........................ yes
    Fuzzing support (Clang only) : ............ no
```

When building with cmake, no configuration summary is available.
It could be that some optimizations are not activated.

I think this is an upstream issue.
