From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lispPackages_new: fixed a bunch of packages
Date: Sun, 13 Nov 2022 14:12:25 +0000
Message-ID: <200573.c1312740913@nixpkgs.nixlore.dev>
In-Reply-To: <200573@nixpkgs.nixlore.dev>
References: <200573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200573#issuecomment-1312740913
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it comes from `/nix/store/kfzj91blvyiy966z7p1ghs633fyjnyl0-cffi-0.24.1//libffi/libffi-types.lisp`
in build script (`nix-shell --pure -A lispPackages_new.sbclPackages.cffi-libffi` on linux too):
```
echo $CL_SOURCE_REGISTRY | tr : "\n"    
/nix/store/lvijpsh5ism8gfkvixp4wibh4hcwwwiz-alexandria-20220707-git//
/nix/store/22bmr1lsrqxfxz0whyxwn5419206sl4m-babel-20200925-git//
/nix/store/kfzj91blvyiy966z7p1ghs633fyjnyl0-cffi-0.24.1//
/nix/store/k0ypdlfyzx0ab1a4sin3ry19r2sac06k-cffi-grovel-0.24.1//
/nix/store/ykhys5nhrzr0ng8xy466brawdi2lkjns-cffi-toolchain-0.24.1//
/nix/store/sxxn64hsf0dnfikp7zjzgfil68gqkipf-trivial-features-20211209-git//
/nix/store/ghz8dmxx4hahlzzq5kpxd18alm1mzigh-source//
```
and 
```
grep ffi.h /nix/store/kfzj91blvyiy966z7p1ghs633fyjnyl0-cffi-0.24.1//libffi/*
/nix/store/kfzj91blvyiy966z7p1ghs633fyjnyl0-cffi-0.24.1//libffi/libffi-types.lisp:(include "ffi/ffi.h")
/nix/store/kfzj91blvyiy966z7p1ghs633fyjnyl0-cffi-0.24.1//libffi/libffi-types.lisp:(include "ffi.h")
```
