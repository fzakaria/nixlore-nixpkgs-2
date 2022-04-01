From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] s2n-tls: disable unsupported feature (post-quantum cryptography) on mips64
Date: Fri, 01 Apr 2022 06:05:08 +0000
Message-ID: <161163.c1085461072@nixpkgs.nixlore.dev>
In-Reply-To: <161163@nixpkgs.nixlore.dev>
References: <161163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161163#issuecomment-1085461072
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000, would you mind taking a look at this?

This package is needed in order for nixpkgs to be used to build `nix` itself -- I think of this as the "second half" of the bootstrapping process.

This commit disables an extremely-experimental feature (post-quantum cryptographic algorithms) when building on a platform that nixpkgs does not yet support; the risk of causing regressions is tiny or zero.

Like most cryptographic codes, the implementation of this feature uses lots of architecture-specific code to make things go faster (or to make them go slower, but execute in constant time).  It would not surprise me if they hadn't gotten around to writing mips64 versions of these routines.

This flag is [recommended by the s2n-tls codebase itself](https://github.com/aws/s2n-tls/blob/cd9190c4c6648e9477d4efc3d3032000a8477cc3/CMakeLists.txt#L17), which says "S2N_NO_PQ Disables all Post Quantum Crypto code. **You likely want this for older compilers or uncommon platforms**."

I tried `S2N_NO_PQ_ASM` but that did not work.  Even with `S2N_NO_PQ_ASM` the build complains:

```
/build/source/pq-crypto/sike_r3/sikep434r3.h:53:6: error: #error -- "Unsupported ARCHITECTURE"
   53 |     #error -- "Unsupported ARCHITECTURE"
```

I suspect that maintainers are not jumping at the chance to merge this PR because they aren't experts on post-quantum cryptography.  I'm not either.  But I don't think it's necessary to be one in order to merge this -- the source code specifically recommends `-DS2N_NO_PQ=ON` as a way to get around build problems on "uncommon platforms" like mips64.

If time-travelers from the future use their quantum computer to break all of nixpkgs' cryptography, you can blame me.
