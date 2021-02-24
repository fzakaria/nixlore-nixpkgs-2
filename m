From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkg-provided OpenBLAS seems completely broken
Date: Wed, 24 Feb 2021 01:37:22 +0000
Message-ID: <114056.c784668883@nixpkgs.nixlore.dev>
In-Reply-To: <114056@nixpkgs.nixlore.dev>
References: <114056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114056#issuecomment-784668883
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is your default integer size?

I'm... not sure? I assume 64-bit? I don't think we're setting anything non-default anywhere... I suspect the code in the build expression:
```nix
  blas64 =
    if blas64_ != null
      then blas64_
      else hasPrefix "x86_64" stdenv.hostPlatform.system;
```

sets blas64 to true here... I could try explicitly changing it and see if that gives a different result.

Indeed if I do `openblas.override { blas64 = false; }` in the repro repository linked in the original issue, the code succeeds... I'm not sure what this means for me though...
