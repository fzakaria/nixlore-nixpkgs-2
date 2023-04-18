From: "GeopJr" <GeopJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crystal: 1.7 -> 1.8
Date: Tue, 18 Apr 2023 20:23:09 +0000
Message-ID: <226371.c1513751057@nixpkgs.nixlore.dev>
In-Reply-To: <226371@nixpkgs.nixlore.dev>
References: <226371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226371#issuecomment-1513751057
X-GitHub-Login: GeopJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll go ahead and tag @straight-shoota in case I missed anything with the LLVM15 + pcre2 migration.

The build and most crystal 1.7 packages succeeded, however while building packages that use the crystal buildCrystalPackage passthru, pcre1 was required:

https://logs.ofborg.org/?attempt_id=01871269-0766-4496-954b-d6cb41723bc1&key=nixos%2Fnixpkgs.226371

```
/nix/store/f4qnwzv6y0nq8lix33jr5ykkyybs6fxf-binutils-2.40/bin/ld: cannot find -lpcre (this usually means you need to install the development package for libpcre): No such file or directory
collect2: error: ld returned 1 exit status
Error: execution of command failed with exit status 1: gcc "${@}" -o /build/source/.crystal/build-source-lib-teeplate-src-lib-file_tree-macros-directory.cr/macro_run  -rdynamic -L/nix/store/8vj98hwkr7glgkdhf345nqlkr5ldywyi-boehm-gc-8.2.2/lib -L/nix/store/pj02km2syw6xc8rdribscls9lpc5g3vr-pcre2-10.42/lib -L/nix/store/mimlcvy3miz847x4icwvi7w8vdn2i3pc-libevent-2.1.12/lib -L/nix/store/xvld1wgp4bj6cscc7in811cnq8k36hb9-libyaml-0.2.5/lib -L/nix/store/2ldgh1qis9p4zf8bgsdm7897gw8vv36g-zlib-1.2.13/lib -L/nix/store/s44s0yzxw4s7nq108css5lcqck6dg6dz-libxml2-2.10.3/lib -L/nix/store/ijk9j536zs30kha06rr966gplwxd7fbg-openssl-3.0.8/lib -lpcre -lm -lgc -lpthread -levent -lrt -lpthread -ldl
```

I just included pcre1 even on the 1.8 builds to fix it, not sure if it's something upstream should be aware of or is expected
