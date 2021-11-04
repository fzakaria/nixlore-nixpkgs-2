From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nix: 2.3.16 -> 2.4
Date: Thu, 04 Nov 2021 15:25:33 +0000
Message-ID: <144197.c961152558@nixpkgs.nixlore.dev>
In-Reply-To: <144197@nixpkgs.nixlore.dev>
References: <144197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144197#issuecomment-961152558
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ```
> > $ nix-build pkgs/top-level/release.nix -A tarball.nixpkgs-basic-release-checks 
> > ```
> >
> >
> >
> >
> >
> >
> >
> >
> >
> >
> >
> > Help wanted.
>
> I've merged #144607, basically deciding that `passthru.tests` and other attributes set through `passthru` should not be part of the find-tarballs.nix thing. This seems sensible to me, but I'm totally ok if anyone thinks we should backtrack on that.

@roberth Maybe I am doing something wrong, but I rebased this branch with master and it is still seeing the same issue:
```
$ nix-build pkgs/top-level/release.nix -A tarball.nixpkgs-basic-release-checks
this derivation will be built:
  /nix/store/hkd38wf1xp6ry6drlmpzcgd0rgj71qlk-nixpkgs-release-checks.drv
building '/nix/store/hkd38wf1xp6ry6drlmpzcgd0rgj71qlk-nixpkgs-release-checks.drv'...
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
checking Nixpkgs on x86_64-linux
error: path '/nix/store/9lq764z0ic1gikr3p6ncilzhhigfii6m-source' is not valid

       … while adding path '/nix/store/9lq764z0ic1gikr3p6ncilzhhigfii6m-source/pkgs/tools/misc/fx_cast'

       at /nix/store/9lq764z0ic1gikr3p6ncilzhhigfii6m-source/pkgs/build-support/nix-gitignore/default.nix:162:5:

          161|   gitignoreFilterSourcePure = filter: patterns: root:
          162|     filterSource (gitignoreFilterPure filter patterns root) root;
             |     ^
          163|

       … while evaluating 'gitignoreFilterSourcePure'

       at /nix/store/9lq764z0ic1gikr3p6ncilzhhigfii6m-source/pkgs/build-support/nix-gitignore/default.nix:161:49:

          160|
          161|   gitignoreFilterSourcePure = filter: patterns: root:
             |                                                 ^
          162|     filterSource (gitignoreFilterPure filter patterns root) root;

       … from call site

       at /nix/store/9lq764z0ic1gikr3p6ncilzhhigfii6m-source/pkgs/tools/misc/fx_cast/node-packages.nix:1697:13:

         1696|       name = args.name + "-package-json";
         1697|       src = nix-gitignore.gitignoreSourcePure [
             |             ^
         1698|         "*"

       … while evaluating the attribute 'src' of the derivation 'fx_cast_bridge-package-json'

       at /nix/store/9lq764z0ic1gikr3p6ncilzhhigfii6m-source/pkgs/stdenv/generic/make-derivation.nix:205:7:

          204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          205|       name =
             |       ^
          206|         let

       … while evaluating the attribute 'installPhase' of the derivation 'node-dependencies-fx_cast_bridge-0.1.2'

       at /nix/store/9lq764z0ic1gikr3p6ncilzhhigfii6m-source/pkgs/stdenv/generic/make-derivation.nix:205:7:

          204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          205|       name =
             |       ^
          206|         let

       … while evaluating the attribute 'buildPhase' of the derivation 'fx_cast_bridge-0.1.2'

       at /nix/store/9lq764z0ic1gikr3p6ncilzhhigfii6m-source/pkgs/stdenv/generic/make-derivation.nix:205:7:

          204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          205|       name =
             |       ^
          206|         let

       … while querying the derivation named 'fx_cast_bridge-0.1.2'
error: builder for '/nix/store/hkd38wf1xp6ry6drlmpzcgd0rgj71qlk-nixpkgs-release-checks.drv' failed with exit code 1;
       last 10 log lines:
       >        … while evaluating the attribute 'buildPhase' of the derivation 'fx_cast_bridge-0.1.2'
       >
       >        at /nix/store/9lq764z0ic1gikr3p6ncilzhhigfii6m-source/pkgs/stdenv/generic/make-derivation.nix:205:7:
       >
       >           204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
       >           205|       name =
       >              |       ^
       >           206|         let
       >
       >        … while querying the derivation named 'fx_cast_bridge-0.1.2'
       For full logs, run 'nix log /nix/store/hkd38wf1xp6ry6drlmpzcgd0rgj71qlk-nixpkgs-release-checks.drv'.
```
