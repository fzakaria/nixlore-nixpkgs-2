From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Introduce `dockerTools.buildNixShellImage`
Date: Thu, 12 May 2022 18:34:29 +0000
Message-ID: <172736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172736
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Continuation of https://github.com/NixOS/nixpkgs/pull/78967, due to popular demand. This PR improves on the old by addressing some reviews:
- @roberth [mentioned](https://github.com/NixOS/nixpkgs/pull/78967#issuecomment-968373240) how it should be documented how it's different from `nix-shell`. I fixed this by just making it essentially the same as `nix-shell`, by looking at the actual Nix source code and replicating that behavior (not ideal, but the easiest solution for now). Also realized that this is really a mix of `nix-shell` and `nix-build`, so I renamed the function to `buildDerivationImage` (but reverted this recently, it's still called `buildNixShellImage` now)
- @SuperSandro2000 [mentioned](https://github.com/NixOS/nixpkgs/pull/78967#discussion_r748921174) a conversion of the docs to markdown, now done. The docs are also updated
- @3noch [mentioned](https://github.com/NixOS/nixpkgs/pull/78967#discussion_r631437086) to make `Cmd` overridable, so I implemented arguments equivalent to the `--command` and `--run` options from `nix-shell`, which allow this now
- And probably more

This adds `buildNixShellImage`, which can be used to create a Docker image with an environment to build a derivation, similar to a `nix-shell`, but almost as pure as `nix-build`:
```nix
with import <nixpkgs> {};
dockerTools.buildNixShellImage {
  drv = hello;
}
```
```
$ nix-build hello.nix
these 8 derivations will be built:
  /nix/store/xmw3a5ln29rdalavcxk1w3m4zb2n7kk6-nix-shell-rc.drv
[...]
Creating layer 56 from paths: ['/nix/store/crpnj8ssz0va2q0p5ibv9i6k6n52gcya-stdenv-linux']
Creating layer 57 with customisation...
Adding manifests...
Done.
/nix/store/cpyn1lc897ghx0rhr2xy49jvyn52bazv-hello-2.12-env.tar.gz

$ docker load -i result
0d9f4c4cd109: Loading layer [==================================================>]   2.56MB/2.56MB
[...]
ab1d897c0697: Loading layer [==================================================>]  10.24kB/10.24kB
Loaded image: hello-2.12-env:pgj9h98nal555415faa43vsydg161bdz

$ docker run -it hello-2.12-env:pgj9h98nal555415faa43vsydg161bdz

[nix-shell:/build]$ buildDerivation
unpacking sources
unpacking source archive /nix/store/8nqv6kshb3vs5q5bs2k600xpj5bkavkc-hello-2.12.tar.gz
[...]
patching script interpreter paths in /nix/store/z5wwy5nagzy15gag42vv61c2agdpz2f2-hello-2.12
checking for references to /build/ in /nix/store/z5wwy5nagzy15gag42vv61c2agdpz2f2-hello-2.12...

[nix-shell:/build]$ $out/bin/hello
Hello, world!
```
This PR was originally sponsored by [Niteo](https://niteo.co/) :sparkles:, but now continued by [Tweag](https://tweag.io) :sparkles:

Ping @tazjin @roberth @flokli @3noch @nlewo @tomberek

###### Things done
- [x] Made sure it can build `pkgs.hello`, `pkgs.libjpeg`, `pkgs.openssl`, `pkgs.bluez-alsa`, `pkgs.id3v2`
- [x] Wrote docs for how to use it
- [x] Built the docs successfully
- [x] Wrote tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/172736
base-commit: 41173fb24d73742f80a49309468135ee946cc070
