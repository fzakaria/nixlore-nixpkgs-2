From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rav1e: fix build with updated Darwin stdenv
Date: Tue, 13 Jun 2023 16:40:13 +0000
Message-ID: <234868.c1589665154@nixpkgs.nixlore.dev>
In-Reply-To: <234868@nixpkgs.nixlore.dev>
References: <234868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234868#issuecomment-1589665154
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this override is still not working, I put a `type strip` in the `postBuild` of `rav1e` and strip seems to still point to cctools-port.

```
> nix repl .
warning: future versions of Nix will require using `--file` to load a file
Welcome to Nix 2.11.1. Type :? for help.

Loading installable ''...
Added 19369 variables.
nix-repl> stdenvCctoolsLlvm = overrideCC stdenv (stdenv.cc.override {bintools = stdenv.cc.bintools.override {bintools = stdenv.cc.bintools.bintools.override { cctools = darwin.cctools-llvm.override { llvmPackages = llvmPackages_15; }; }; };})
nix-repl> :b rav1e.override { stdenv = stdenvCctoolsLlvm; }
error: builder for '/nix/store/s0zib706v36smjh066288l1v5dp37cj1-rav1e-0.6.6.drv' failed with exit code 1;
       last 10 log lines:
       >    Compiling arg_enum_proc_macro v0.3.2
       >    Compiling simd_helpers v0.1.0
       >    Compiling scan_fmt v0.2.6
       >    Compiling y4m v0.8.0
       >    Compiling git2 v0.15.0
       >    Compiling built v0.5.2
       >    Compiling rav1e v0.6.6 (/private/tmp/nix-build-rav1e-0.6.6.drv-0/rav1e-0.6.6.tar.gz)
       >     Finished release [optimized + debuginfo] target(s) in 8m 47s
       > BLAAAAH
       > strip is /nix/store/nr4b3hbhh1izmcngzryb26rhwk37gkvz-cctools-binutils-darwin-973.0.1/bin/strip
       For full logs, run 'nix log /nix/store/s0zib706v36smjh066288l1v5dp37cj1-rav1e-0.6.6.drv'.
> ls -l /nix/store/nr4b3hbhh1izmcngzryb26rhwk37gkvz-cctools-binutils-darwin-973.0.1/bin/strip
lrwxr-xr-x  1 root  nixbld  74  1 jan  1970 /nix/store/nr4b3hbhh1izmcngzryb26rhwk37gkvz-cctools-binutils-darwin-973.0.1/bin/strip@ -> /nix/store/p42pyk9rzvdpv0gxc3rx2jx9hh4pck76-cctools-port-973.0.1/bin/strip
```

This is on `9bb343d628ba (HEAD, upstream/master) Merge pull request #237548 from rnhmjoj/pr-fix-rel` to try to reproduce the build failure.
