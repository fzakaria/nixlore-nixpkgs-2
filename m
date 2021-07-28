From: "LoganBarnett" <LoganBarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Crystal broken on darwin/macOS (not just 0.32.x)
Date: Wed, 28 Jul 2021 21:33:59 +0000
Message-ID: <131268.c888636744@nixpkgs.nixlore.dev>
In-Reply-To: <131268@nixpkgs.nixlore.dev>
References: <131268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131268#issuecomment-888636744
X-GitHub-Login: LoganBarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the fast response, folks!

TIL about `gh` and `nixpkgs-review`. Slick!

There's quite a bit of output here, but the short of it I think is that now it breaks at 0_33.
``` sh
$ nixpkgs-review pr 131808
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/131808/head:refs/nixpkgs-review/1
remote: Enumerating objects: 391, done.
remote: Counting objects: 100% (336/336), done.
remote: Compressing objects: 100% (152/152), done.
remote: Total 391 (delta 228), reused 246 (delta 177), pack-reused 55
Receiving objects: 100% (391/391), 855.50 KiB | 7.31 MiB/s, done.
Resolving deltas: 100% (228/228), completed with 74 local objects.
From https://github.com/NixOS/nixpkgs
 * [new branch]              master                -> refs/nixpkgs-review/0
 * [new ref]                 refs/pull/131808/head -> refs/nixpkgs-review/1
$ git worktree add /Users/logan/.cache/nixpkgs-review/pr-131808/nixpkgs 3cc3160fe6cb3b85ac9b8f77b4c5d3b68f9c2962
Preparing worktree (detached HEAD 3cc3160fe6c)
Updating files: 100% (27197/27197), done.
HEAD is now at 3cc3160fe6c Merge pull request #131860 from fpletz/pkgs/jool-4.1.5
$ git merge --no-commit --no-ff 2d9674ecf5636d0be34b428d4f853eb71e36d0ff
Automatic merge went well; stopped before committing as requested
warning: ignoring the user-specified setting 'experimental-features', because it is a restricted setting and you are not a trusted user
warning: ignoring the user-specified setting 'system', because it is a restricted setting and you are not a trusted user
$ nix --experimental-features nix-command build --no-link --keep-going -f /Users/logan/.cache/nixpkgs-review/pr-131808/build.nix
warning: ignoring the user-specified setting 'experimental-features', because it is a restricted setting and you are not a trusted user
copying path '/nix/store/rbdh6qwh9b310mgy1j8xz1p9gxjc9lg4-install-shell-files' from 'https://cache.nixos.org'...
copying path '/nix/store/i2yanx31r9vs1mc9asp561818f265aq6-jq-1.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/6azv1j24pzr3s1si3mas4k4krw7habnh-readline-6.3p08-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/00kfi2iw9dvr92dxidxqd6wqdw86m3mw-source' from 'https://cache.nixos.org'...
copying path '/nix/store/0b3fhvz23sr3zd4kdkhmsa5zhypn0fsl-source' from 'https://cache.nixos.org'...
copying path '/nix/store/33p4k6y60p70xyf1jnd6wjz8x75r16lw-source' from 'https://cache.nixos.org'...
copying path '/nix/store/344nrb9j3ijynmdqml32x599cmwgj9jg-source' from 'https://cache.nixos.org'...
copying path '/nix/store/3z9jb2nhpw5n1xl3lxcpwwjwzayxddjl-source' from 'https://cache.nixos.org'...
copying path '/nix/store/4pxrhlwdwh5ai4lxhm5kmfbhsi3ljv6n-source' from 'https://cache.nixos.org'...
copying path '/nix/store/5k6bc017pcnysjgi3qkglq7v5rrsrx2v-source' from 'https://cache.nixos.org'...
copying path '/nix/store/7rdw2dlf261kh7h83ynkxl45cghr1w18-source' from 'https://cache.nixos.org'...
copying path '/nix/store/82mrg136a2z904crr9qqq7y3dpf25x5j-source' from 'https://cache.nixos.org'...
copying path '/nix/store/a7zqz0ymk0shixjgnp5g3w99mp9389m2-source' from 'https://cache.nixos.org'...
copying path '/nix/store/avmk9plx92qxhzggh9rci8cfhy76dhk7-source' from 'https://cache.nixos.org'...
copying path '/nix/store/bsmrpn35khgrwsprykq8yvyhcnclxhm7-source' from 'https://cache.nixos.org'...
copying path '/nix/store/cckyvddacggyfsn253anjq9pd6glhzgx-source' from 'https://cache.nixos.org'...
copying path '/nix/store/g7xcw9b2h7rnaxkhiv6cc7hbgrc217bx-source' from 'https://cache.nixos.org'...
copying path '/nix/store/inqap1yf1vq1pxvxn452kklpqipwqk5y-source' from 'https://cache.nixos.org'...
copying path '/nix/store/jbx8rfcsql90hc8xjrrb4pgwr7vszbm2-source' from 'https://cache.nixos.org'...
copying path '/nix/store/l78ig7f18abnv179rviyz383bvhk1p94-source' from 'https://cache.nixos.org'...
copying path '/nix/store/m03i2vw8s861a33h4kav1sd5glsvyj8w-source' from 'https://cache.nixos.org'...
copying path '/nix/store/m5hn50cknr366xd79rh6dhnhhbx6l4fm-source' from 'https://cache.nixos.org'...
copying path '/nix/store/pny099a2hy4hcwmmgxlhgajbpkzr9yqi-source' from 'https://cache.nixos.org'...
copying path '/nix/store/q1z2vjd8hankjbw59sxbkr9aaqwmm6lw-source' from 'https://cache.nixos.org'...
copying path '/nix/store/sdsl1i1rgvx8cj2l23iasmqkcgj180il-source' from 'https://cache.nixos.org'...
copying path '/nix/store/v2c1bjlgk6vcxcc1c30av5ascxqr0hdm-source' from 'https://cache.nixos.org'...
copying path '/nix/store/vzzy9s4vfk6llswbis85rdfwf9bfky7g-source' from 'https://cache.nixos.org'...
copying path '/nix/store/w6nad3hbav7bbs1gb6bq0z59vw2mm2vs-source' from 'https://cache.nixos.org'...
building '/nix/store/fni7j6mlgzay4mgnydfhjys2lp83nyxq-crystal-0.33.0-1-darwin-x86_64.tar.gz.drv'...
building '/nix/store/0pblaikfk6r06hy0hmffilibrq0cz3m5-crystal-lib.drv'...
building '/nix/store/zavaqv83lzyxqazv3zmcfph1fk52pmyi-crystal-binary-0.33.0.drv'...
building '/nix/store/1yc2c3bj70zp4qlmzgx4g02v8avyp586-crystal-lib.drv'...
building '/nix/store/my4dbgdf3xly9f7nmb91miyiimizavwi-crystal-0.33.0.drv'...
[1/4/25 built, 28 copied (6.4/6.4 MiB), 1.6 MiB DL] building crystal-0.33.0 (checkPhase): ld: warning: directory not found for option '-L/nix/store/qj6llsa4fjppph8fj0rhv9fqyp52z2f6 

builder for '/nix/store/my4dbgdf3xly9f7nmb91miyiimizavwi-crystal-0.33.0.drv' failed with exit code 2; last 10 log lines:
    Semantic: instance var doesn't infer type to be nilable if using self.class in call in assign
    Semantic: pointer allows using pointer with subclass
    Semantic: primitives types pointer of int
  
  Failures:
  
    1) Crystal::Command::FormatCommand formats stdin (bug + show-backtrace)
  
  Error running at_exit handler: Nil assertion failed
  make: *** [Makefile:89: compiler_spec] Error 1
cannot build derivation '/nix/store/pha43pd85jrz09dp89b8q01x73p0jpcb-crystal-0.34.0.drv': 1 dependencies couldn't be built
building '/nix/store/4n87nhmj3vadna53nz1qycs9990p97jk-crystal-lib.drv'...
cannot build derivation '/nix/store/jd5pdzd0h07kmbz71n72p4lwxs988x8c-crystal-0.35.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5xwlhghzw0qrvnf0xy8m4p626pk9g6k4-crystal-0.36.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mdrw66hv4n4qfr6ahq73ygjxlyqf4lg4-crystal-1.0.0.drv': 1 dependencies couldn't be built
building '/nix/store/ald0s5dx50cax7g73zi3b080dng5vm08-crystal-lib.drv'...
cannot build derivation '/nix/store/q61qk26jlwyl7v0qvgwsb4qa9shj07yl-lucky-cli-0.26.0.drv': 1 dependencies couldn't be built
building '/nix/store/dvbhz7j0ndc4qbz2r9n6022yq170vnly-crystal-lib.drv'...
building '/nix/store/j32h8gbf62kxnyr2xrzw59hxs6xzh98q-crystal-lib.drv'...
building '/nix/store/kysg194jcxkw8xg9b0kd6z5mk227n0d9-crystal-lib.drv'...
cannot build derivation '/nix/store/1y2g53kf9hbbx8hiba8yia3g6479lgbf-shards-0.11.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/p2wcvvml6fz61gklrag74jb06m5113ng-shards-0.14.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ip70p46b8qa26y672xrj941b6ls18iiw-ameba-0.14.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/r31j1lk7zbf40bv056v9rjqz1z579wka-crystal2nix-0.1.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/a9b6mvr1vkkrrvxjr34wj33nnwygrpp0-icr-unstable-2021-03-14.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/5yjr1i38y7nphgcl7al3p3f4zmrskgsc-mint-0.14.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/kkd4bf17vxxszavnjjbg4s39bi6544xh-oq-1.2.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/i9nhq9p2ir5f4nqkx72lvmn0jnjqd4a6-thicket-0.1.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/yaw12q07zif10wdmr7c8jvvbk3z7qnrc-scry-0.9.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/vlmf0pkf8fshclazwcl9h7nqy3faw5aa-review-shell.drv': 15 dependencies couldn't be built
error: build of '/nix/store/vlmf0pkf8fshclazwcl9h7nqy3faw5aa-review-shell.drv' failed

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/131808

15 packages failed to build:
ameba crystal crystal2nix crystal_0_33 crystal_0_34 crystal_0_35 crystal_0_36 icr lucky-cli mint oq scry shards shards_0_11 thicket

warning: ignoring the user-specified setting 'experimental-features', because it is a restricted setting and you are not a trusted user
error: build log of '/nix/store/ip70p46b8qa26y672xrj941b6ls18iiw-ameba-0.14.3.drv' is not available
warning: ignoring the user-specified setting 'experimental-features', because it is a restricted setting and you are not a trusted user
error: build log of '/nix/store/2wsq6n63cnwhzanwrb5f97y9wybpmg3c-ameba-0.14.3' is not available
warning: ignoring the user-specified setting 'experimental-features', because it is a restricted setting and you are not a trusted user
error: build log of '/nix/store/mdrw66hv4n4qfr6ahq73ygjxlyqf4lg4-crystal-1.0.0.drv' is not available
warning: ignoring the user-specified setting 'experimental-features', because it is a restricted setting and you are not a trusted user
error: build log of '/nix/store/rjb9bpvr2lcw7m87rgvchkik8hvvp3ql-crystal-1.0.0' is not available
warning: ignoring the user-specified setting 'experimental-features', because it is a restricted setting and you are not a trusted user
error: build log of '/nix/store/r31j1lk7zbf40bv056v9rjqz1z579wka-crystal2nix-0.1.1.drv' is not available
warning: ignoring the user-specified setting 'experimental-features', because it is a restricted setting and you are not a trusted user
error: build log of '/nix/store/d0pflah4aa63chfr88k3iazs995msrlp-crystal2nix-0.1.1' is not available
warning: ignoring the user-specified setting 'experimental-features', because it is a restricted setting and you are not a trusted user
$ nix-shell /Users/logan/.cache/nixpkgs-review/pr-131808/shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-131808]$ crystal
bash: crystal: command not found
```
