From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: collision when creating an env with liblapack and openblas
Date: Mon, 22 Aug 2022 13:23:21 +0000
Message-ID: <187875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187875
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

I am trying to create a docker image with both openblas and liblapack but they collide.
Shouldn't openblas refer to liblapack libraries directly ? I dont know these 2 libraries much so looking for the maintainer's feedback.

I've dropped this file "test.nix" in my nixpkgs checkout (a fork of unstable a7855f2235a1876f97473a76151fec2afa02b287)
```
with import ./. {};

buildEnv {
  name = "test";
  paths = [
    openblas
    liblapack
  ];
}
```
then build it
```
$ nix-build test.nix   
this derivation will be built:
  /nix/store/v91bpfdirz41pk5iawn97m4vss0ksjf2-test.drv
this path will be fetched (2.61 MiB download, 11.49 MiB unpacked):
  /nix/store/dpb9w4hjaqnnladvfmpxbxdr17szxpz9-liblapack-3.10.1
copying path '/nix/store/dpb9w4hjaqnnladvfmpxbxdr17szxpz9-liblapack-3.10.1' from 'https://cache.nixos.org'...
building '/nix/store/v91bpfdirz41pk5iawn97m4vss0ksjf2-test.drv'...
error: collision between `/nix/store/dpb9w4hjaqnnladvfmpxbxdr17szxpz9-liblapack-3.10.1/lib/liblapack.so.3' and `/nix/store/x1k3di4axjkq4jiy32k16s57867254rq-openblas-0.3.20/lib/liblapack.so.3'
note: keeping build directory '/tmp/nix-build-test.drv-0'
error: builder for '/nix/store/v91bpfdirz41pk5iawn97m4vss0ksjf2-test.drv' failed with exit code 25;
       last 1 log lines:
       > error: collision between `/nix/store/dpb9w4hjaqnnladvfmpxbxdr17szxpz9-liblapack-3.10.1/lib/liblapack.so.3' and `/nix/store/x1k3di4axjkq4jiy32k16s57867254rq-openblas-0.3.20/lib/liblapack.so.3'
       For full logs, run 'nix log /nix/store/v91bpfdirz41pk5iawn97m4vss0ksjf2-test.drv'.
```
### Notify maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187875
