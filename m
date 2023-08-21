From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages.autoAddOpenGLRunpathHook: fix to skip unsupported
Date: Mon, 21 Aug 2023 23:38:30 +0000
Message-ID: <245789.c1687201967@nixpkgs.nixlore.dev>
In-Reply-To: <245789@nixpkgs.nixlore.dev>
References: <245789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245789#issuecomment-1687201967
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/commit/03e72e46cbbde146046bbc85fca41e90bcebad57 seems to have introduced a regression, affecting pytorchWithCuda&c:

```
❯ NIXPKGS_ALLOW_UNFREE=1 nix build --impure github:NixOS/nixpkgs/03e72e4#cudaPackages.cuda_cudart
❯ patchelf --print-rpath result/lib/libcudart.so
$ORIGIN
❯ NIXPKGS_ALLOW_UNFREE=1 nix build --impure github:NixOS/nixpkgs/6a83031#cudaPackages.cuda_cudart
/run/opengl-driver/lib:$ORIGIN
```

...I wonder if we could somehow unit-test these helper functions (`isELF`, `isDynamic`, etc) separately from everything else. We could e.g. compare `"${hello}/bin/hello"` and `"${pkgsStatic.hello}/bin/hello"`
