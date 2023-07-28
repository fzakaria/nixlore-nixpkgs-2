From: "svniemeijer" <svniemeijer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: invalid opcode in libtiledb.so.2.8
Date: Fri, 28 Jul 2023 12:17:17 +0000
Message-ID: <245400.c1655583891@nixpkgs.nixlore.dev>
In-Reply-To: <245400@nixpkgs.nixlore.dev>
References: <245400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245400#issuecomment-1655583891
X-GitHub-Login: svniemeijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that adding `"-DCOMPILER_SUPPORTS_AVX2=FALSE"` to `cmakeFlags` in the derivation does the trick.
However, this then removes all AVX code from the library. So any [runtime check](https://discourse.nixos.org/t/packages-in-nixpkgs-cache-build-with-avx-instructions/30991/11) will then also no longer work.

Unless anyone has any better ideas, I would propose to introduce a `useAVX2 ? false` option to the derivation and then use:
```
  cmakeFlags = [
    "-DTILEDB_WERROR=0"
  ] ++ lib.optional (!useAVX2) "-DCOMPILER_SUPPORTS_AVX2=FALSE";
```
