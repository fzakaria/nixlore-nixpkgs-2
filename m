From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gccCrossStageStatic: enable dynamic libraries, rename it
Date: Sun, 02 Jul 2023 08:26:54 +0000
Message-ID: <238154.c1616444736@nixpkgs.nixlore.dev>
In-Reply-To: <238154@nixpkgs.nixlore.dev>
References: <238154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238154#issuecomment-1616444736
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
+ lib.optionalString (targetPlatform != hostPlatform && withoutTargetLibc && enableShared)
  (lib.optionalString (!stdenv.targetPlatform.isPower) ''
    echo 'libgcc.a: crti.o crtn.o' >> libgcc/Makefile.in
  '' + ''
    echo 'SHLIB_LC=' >> libgcc/Makefile.in
  '')
```

It's a very scary hack to change `libgcc`. Whould be nice to have it upstreamed in some form.
