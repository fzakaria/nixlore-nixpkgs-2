From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal-bootstrap.findutils: init at 4.4.2
Date: Sun, 06 Aug 2023 03:11:47 +0000
Message-ID: <245846.c1666692319@nixpkgs.nixlore.dev>
In-Reply-To: <245846@nixpkgs.nixlore.dev>
References: <245846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245846#issuecomment-1666692319
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My nix daemon might be misconfigured so it thinks my system can't build `i686-linux`.

```
[davidak@gaming:~/code/nixpkgs]$ nix run github:Mic92/nixpkgs-review -- pr --post-result 245846
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/245846/head:refs/nixpkgs-review/1
remote: Enumerating objects: 16, done.
remote: Counting objects: 100% (12/12), done.
remote: Compressing objects: 100% (5/5), done.
remote: Total 16 (delta 7), reused 9 (delta 7), pack-reused 4
Unpacking objects: 100% (16/16), 274.59 KiB | 2.16 MiB/s, done.
From https://github.com/NixOS/nixpkgs
   e24d9ffc2da7..1b29ae46568e  master                -> refs/nixpkgs-review/0
 + 96672039104b...52ec937b7786 refs/pull/245846/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/davidak/.cache/nixpkgs-review/pr-245846/nixpkgs 1b29ae46568ef048c99d8dda95b3bbb17b6c4ff5
Preparing worktree (detached HEAD 1b29ae46568e)
Updating files: 100% (36477/36477), done.
HEAD is now at 1b29ae46568e Merge pull request #246208 from XYenon/master
$ git merge --no-commit --no-ff 52ec937b7786187feb97c4570839b100745cb1e6
Automatic merge went well; stopped before committing as requested

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/245846

2 packages marked as broken and skipped:
minimal-bootstrap.findutils minimal-bootstrap.test

error: cannot find flake 'flake:None' in the flake registries
error: cannot find flake 'flake:None' in the flake registries
Posting result comment on https://github.com/NixOS/nixpkgs/pull/245846
$ /run/current-system/sw/bin/nom-shell /home/davidak/.cache/nixpkgs-review/pr-245846/shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-245846]$ nix build -f nixpkgs/ minimal-bootstrap.findutils
error: Package ‘tinycc-mes-unstable-2023-04-20’ in «unknown-file» is not available on the requested hostPlatform:
         hostPlatform.config = "x86_64-unknown-linux-gnu"
         package.meta.platforms = [
           "i686-linux"
         ]
         package.meta.badPlatforms = [ ]
       , refusing to evaluate.

       a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnsupportedSystem = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnsupportedSystem = true; }
       to ~/.config/nixpkgs/config.nix.
(use '--show-trace' to show detailed location information)

export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1
```

Build fails on `x86_64`. Might is expected:

>Note that `mes` is currently only able to bootstrap from `M2` on `i686-linux`

```
[nix-shell:~/.cache/nixpkgs-review/pr-245846]$ nix build -f nixpkgs/ minimal-bootstrap.findutils --impure
error: builder for '/nix/store/spw0z56pild0ppami3c61cklyrjcin8x-gcc-mes-2.95.3.drv' failed with exit code 1;
       last 15 log lines:
       > + export ac_cv_func_setlocale=no
       > + ac_cv_func_setlocale=no
       > + export 'OLDCC=tcc -B /nix/store/krfwz5bnsm34s8di6xg90gkibsfys5pq-tinycc-mes-libs-unstable-2023-04-20/lib -D __GLIBC_MINOR__=6'
       > + OLDCC=tcc -B /nix/store/krfwz5bnsm34s8di6xg90gkibsfys5pq-tinycc-mes-libs-unstable-2023-04-20/lib -D __GLIBC_MINOR__=6
       > + export 'CC_FOR_BUILD=tcc -B /nix/store/krfwz5bnsm34s8di6xg90gkibsfys5pq-tinycc-mes-libs-unstable-2023-04-20/lib -D __GLIBC_MINOR__=6'
       > + CC_FOR_BUILD=tcc -B /nix/store/krfwz5bnsm34s8di6xg90gkibsfys5pq-tinycc-mes-libs-unstable-2023-04-20/lib -D __GLIBC_MINOR__=6
       > + export AR=ar
       > + AR=ar
       > + export RANLIB=ranlib
       > + RANLIB=ranlib
       > + export 'ac_cv_c_float_format=IEEE (little-endian)'
       > + ac_cv_c_float_format=IEEE (little-endian)
       > + bash ./configure --build=x86_64-unknown-linux-gnu --host=x86_64-unknown-linux-gnu --enable-static --disable-shared --disable-werror --prefix=/nix/store/g6bv927078ahilvxnzvbvsq3mb5ryy2l-gcc-mes-2.95.3
       > Invalid configuration `x86_64-unknown-linux-gnu': machine `x86_64-unknown' not recognized
       > Unrecognized build system name x86_64-unknown-linux-gnu.
       For full logs, run 'nix log /nix/store/spw0z56pild0ppami3c61cklyrjcin8x-gcc-mes-2.95.3.drv'.
error: 1 dependencies of derivation '/nix/store/p2g8wvqric4ny7b2p83pqcdjbrg69wla-gcc-2.95.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ibg90xdaxjih7r3359p18vb45raqz483-glibc-2.2.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jf3n45sqqaa5n4srsb9jc0j8f1ri0a6w-findutils-4.4.2.drv' failed to build
```

Builds successful on `i686-linux`.

```
[nix-shell:~/.cache/nixpkgs-review/pr-245846-1]$ nix build -f nixpkgs/ minimal-bootstrap.findutils --impure --system i686-linux
```
