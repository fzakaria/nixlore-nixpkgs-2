From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Tue, 22 Jun 2021 04:01:29 +0000
Message-ID: <127736.c865509548@nixpkgs.nixlore.dev>
In-Reply-To: <127736@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#issuecomment-865509548
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the last error I got, after explicitely adding oil to the set of allowedRequisites
```
error: output '/nix/store/v0vs6aw6mpxcy2lsdnz3k5q0a8kr4jyf-bootstrap-stage3-stdenv-darwin' is not allowed to refer to the following paths:
         /nix/store/aqj0kzpan8z7y39qsy7mfawppvik50gm-ncurses-6.2
         /nix/store/hv7s7fgnlqrprld2xpp3brj24am0j2vb-readline-6.3p08
```

I verified that the resulting setup file (inside bootstrap-stage3-stdenv-darwin) doesn't contain explicit references to those.
However at the top of the file, there are the 3 following lines
```
export SHELL=/nix/store/r40yk9kxjf6s4r97jz71nkjb33y0kmiv-bash-oil/bin/bash
initialPath="/nix/store/6jysbyhc43sjvfiyh1bpvi1n3zbz212r-bootstrap-tools"
defaultNativeBuildInputs="/nix/store/4q88vhj678qfp5zz72k2vkmxfh6qn0h5-xz-5.2.5-bin /nix/store/mjjy30kxz775bhhi6j9phw81qh6dsbrf-move-docs.sh /nix/store/kxw6q8v6isaqjm702d71n2421cxamq68-make-symlinks-relative.sh /nix/store/cl3qd985p1yxyfkj96v0hqxiy3w69xq5-compress-man-pages.sh /nix/store/h54dzwd7rdh2jlcv91424csl6d0ccgjy-strip.sh /nix/store/bnj8d7mvbkg3vdb07yz74yhl3g107qq5-patch-shebangs.sh /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh /nix/store/1i5y55x4b4m9qkx5dqbmr1r6bvrqbanw-multiple-outputs.sh /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh /nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh /nix/store/pr6nzbscdpg94yvr151lrif2kg0csx7b-reproducible-builds.sh /nix/store/swshwzk51022n8wl4vbq5mlaayd2syhq-bootstrap-stage0-clang-wrapper-7.1.0"
defaultBuildInputs="/nix/store/s952sjn7hj8z1z0j3yq5f3gklyvvqji5-swift-corefoundation /nix/store/r40yk9kxjf6s4r97jz71nkjb33y0kmiv-bash-oil"
```

Perhaps the forbidden references are in one of those. 

Here are the forbidden dependency
```
 nix why-depends /nix/store/swshwzk51022n8wl4vbq5mlaayd2syhq-bootstrap-stage0-clang-wrapper-7.1.0 /nix/store/hv7s7fgnlqrprld2xpp3brj24am0j2vb-readline-6.3p08
/nix/store/swshwzk51022n8wl4vbq5mlaayd2syhq-bootstrap-stage0-clang-wrapper-7.1.0
└───bin/clang: …#! /nix/store/r40yk9kxjf6s4r97jz71nkjb33y0kmiv-bash-oil/bin/bash.set -eu -o pi…
    → /nix/store/r40yk9kxjf6s4r97jz71nkjb33y0kmiv-bash-oil
    └───bin/bash: …#!/nix/store/3g99zqw1dzgaxnm9macy1h2w5lqsbi2s-oil-0.8.11/bin/osh.exec /nix/st…
        → /nix/store/3g99zqw1dzgaxnm9macy1h2w5lqsbi2s-oil-0.8.11
        └───bin/oil.ovm: ….p.................../nix/store/hv7s7fgnlqrprld2xpp3brj24am0j2vb-readline-6.3p08
            → /nix/store/hv7s7fgnlqrprld2xpp3brj24am0j2vb-readline-6.3p08

❯ nix why-depends /nix/store/swshwzk51022n8wl4vbq5mlaayd2syhq-bootstrap-stage0-clang-wrapper-7.1.0 /nix/store/aqj0kzpan8z7y39qsy7mfawppvik50gm-ncurses-6.2
/nix/store/swshwzk51022n8wl4vbq5mlaayd2syhq-bootstrap-stage0-clang-wrapper-7.1.0
└───bin/clang: …#! /nix/store/r40yk9kxjf6s4r97jz71nkjb33y0kmiv-bash-oil/bin/bash.set -eu -o pi…
    → /nix/store/r40yk9kxjf6s4r97jz71nkjb33y0kmiv-bash-oil
    └───bin/bash: …#!/nix/store/3g99zqw1dzgaxnm9macy1h2w5lqsbi2s-oil-0.8.11/bin/osh.exec /nix/st…
        → /nix/store/3g99zqw1dzgaxnm9macy1h2w5lqsbi2s-oil-0.8.11
        └───bin/oil.ovm: ….p.................../nix/store/hv7s7fgnlqrprld2xpp3brj24am0j2vb-readline-6.3p08
            → /nix/store/hv7s7fgnlqrprld2xpp3brj24am0j2vb-readline-6.3p08
            └───lib/libhistory.6.3.dylib: ….h.................../nix/store/aqj0kzpan8z7y39qsy7mfawppvik50g
                → /nix/store/aqj0kzpan8z7y39qsy7mfawppvik50gm-ncurses-6.2
```

so no matter what we do, we need to have those in allowed requisites otherwise the build will fail.
In darwin bootstrap-tools stage 4 there is a line of code to explicitely remove dependency on ncurses, so I wonder if that really is a good thing to add ncurses to the dependency tree.
