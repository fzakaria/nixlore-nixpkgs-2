From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix build on darwin for `python-rtmidi` and `rtmidi-python`
Date: Sat, 19 Feb 2022 17:38:59 +0000
Message-ID: <160302.c1046069175@nixpkgs.nixlore.dev>
In-Reply-To: <160302@nixpkgs.nixlore.dev>
References: <160302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160302#issuecomment-1046069175
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 160302` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- cantoolz
- python310Packages.mido
- python310Packages.python-rtmidi
- python310Packages.rtmidi-python

  3 packages built:

- python39Packages.mido
- python39Packages.python-rtmidi
- python39Packages.rtmidi-python

I guess this may be expected; I think I recall seeing something about 3.10 not being in working order yet?

Here's the console log, in case:
```console
$ nixpkgs-review pr 160302
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/160302/head:refs/nixpkgs-review/1
remote: Enumerating objects: 30599, done.
remote: Counting objects: 100% (10688/10688), done.
remote: Compressing objects: 100% (89/89), done.
remote: Total 30599 (delta 10623), reused 10640 (delta 10595), pack-reused 19911
Receiving objects: 100% (30599/30599), 47.09 MiB | 4.05 MiB/s, done.
Resolving deltas: 100% (20888/20888), completed with 2703 local objects.
From https://github.com/NixOS/nixpkgs
   191026b9cf7..1af66969f85  master                -> refs/nixpkgs-review/0
 + f0f6917fd6b...83fdcef7384 refs/pull/160302/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /Users/abathur/.cache/nixpkgs-review/pr-160302/nixpkgs 1af66969f854dd0377606561fb8e81fc83784b87
Preparing worktree (detached HEAD 1af66969f85)
Updating files: 100% (29567/29567), done.
HEAD is now at 1af66969f85 Merge pull request #147107 from mkg20001/flutter
$ git merge --no-commit --no-ff 83fdcef7384a016ac7fbf9e4d41bb7fca85cb514
Auto-merging pkgs/top-level/python-packages.nix
Automatic merge went well; stopped before committing as requested
$ nix --experimental-features nix-command build --no-link --keep-going -f /Users/abathur/.cache/nixpkgs-review/pr-160302/build.nix
Failed to find a machine for remote build!
derivation: 0fjx2907g8yp3609220mdqv63ivilkaq-python3-3.10.2.drv
required (system, features): (x86_64-darwin, )
1 available machines:
(systems, maxjobs, supportedFeatures, mandatoryFeatures)
(x86_64-linux, 16, , )
Failed to find a machine for remote build!
derivation: 0vqccwc41n0vsg0y18wsrkflp1ppd73j-python3.9-python-rtmidi-1.4.9.drv
required (system, features): (x86_64-darwin, )
1 available machines:
(systems, maxjobs, supportedFeatures, mandatoryFeatures)
(x86_64-linux, 16, , )
Failed to find a machine for remote build!
derivation: qhfwn1sr2s6gwy4x4nlyq122grr7rmmd-python3.9-rtmidi-python-0.2.2.drv
required (system, features): (x86_64-darwin, )
1 available machines:
(systems, maxjobs, supportedFeatures, mandatoryFeatures)
(x86_64-linux, 16, , )
error: builder for '/nix/store/0dyi5cx8imhhlf60f6fij43vykyhvmp1-python3.9-ipython-8.0.1.drv' failed with exit code 1;
       last 10 log lines:
       > 3.75s call     IPython/extensions/tests/test_autoreload.py::TestAutoreload::test_autoload_newly_added_objects
       > 3.48s call     IPython/extensions/tests/test_autoreload.py::TestAutoreload::test_smoketest_autoreload
       > 3.39s call     IPython/extensions/tests/test_autoreload.py::TestAutoreload::test_smoketest_aimport
       > 2.98s call     IPython/core/tests/test_debugger.py::test_xmode_skip
       > 2.70s call     IPython/core/tests/test_debugger.py::test_where_erase_value
       > 2.30s call     IPython/terminal/tests/test_debug_magic.py::test_debug_magic_passes_through_generators
       > 1.93s call     IPython/terminal/tests/test_embed.py::test_nest_embed
       > =========================== short test summary info ============================
       > FAILED IPython/lib/tests/test_clipboard.py::test_clipboard_get - FileNotFound...
       > ====== 1 failed, 937 passed, 88 skipped, 11 warnings in 97.56s (0:01:37) =======
       For full logs, run 'nix log /nix/store/0dyi5cx8imhhlf60f6fij43vykyhvmp1-python3.9-ipython-8.0.1.drv'.
error: 1 dependencies of derivation '/nix/store/hff40aps8i1ggxp1xsi53vzhmlmwvsz1-python3.9-python-dotenv-0.19.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/x8dk9lwbzzyqghx6nd0xb8xc1bba0v6b-python3.9-Flask-2.0.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/d61vkzhm1b8j67x93g031av4y33i60a8-cantoolz-3.7.0.drv' failed to build
error: builder for '/nix/store/0fjx2907g8yp3609220mdqv63ivilkaq-python3-3.10.2.drv' failed with exit code 2;
       last 10 log lines:
       > ld: warning: directory not found for option '-L/nix/store/pcvpnswb95ayzbbj1ja4j8297ck6kbpd-tzdata-2021e/lib'
       > DYLD_LIBRARY_PATH=/private/tmp/nix-build-python3-3.10.2.drv-0/Python-3.10.2 ./python.exe -E -S -m sysconfig --generate-posix-vars ;\
       > if test $? -ne 0 ; then \
       >  echo "generate-posix-vars failed" ; \
       >  rm -f ./pybuilddir.txt ; \
       >     exit 1 ; \
       > fi
       > /nix/store/vssrny41k0mr33jclrrn67rxhbdpwrr0-bash-5.1-p12/bin/bash: line 6: 63144 Killed: 9               DYLD_LIBRARY_PATH=/private/tmp/nix-build-python3-3.10.2.drv-0/Python-3.10.2 ./python.exe -E -S -m sysconfig --generate-posix-vars
       > generate-posix-vars failed
       > make: *** [Makefile:615: pybuilddir.txt] Error 1
       For full logs, run 'nix log /nix/store/0fjx2907g8yp3609220mdqv63ivilkaq-python3-3.10.2.drv'.
error: 1 dependencies of derivation '/nix/store/h6ywlkb8np5ama240dnl38mmq4q77gmb-hook.drv' failed to build
error: 1 dependencies of derivation '/nix/store/a6bmq0d8q4bf70vma4snk6nm0fp1h972-pip-install-hook.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nqd6z2cllisbmw001231y24llhvjwpqm-python-imports-check-hook.sh.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2vcghhm8q3hfkjyb68mx8w51grnsq59d-setuptools-57.2.0-sdist.tar.gz.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dn5hbbvzbyj3y54iyc8y0w1yp1f04dda-setuptools-setup-hook.drv' failed to build
error: 4 dependencies of derivation '/nix/store/k5a7q8cqa0cvkfdq7v3vsf30pnm3xlwf-python3.10-bootstrapped-pip-21.3.1.drv' failed to build
error: 7 dependencies of derivation '/nix/store/30iw80xagsc478kh24gv2nl8ywyx8kwr-python3.10-setuptools-57.2.0.drv' failed to build
error: 2 dependencies of derivation '/nix/store/v9ssrcgs68r91j8mq4fyfwh1zggcjbvl-python-catch-conflicts-hook.drv' failed to build
error: 2 dependencies of derivation '/nix/store/ialxvxs4jrrn05dx9b2bpxs1f7izaly1-setuptools-check-hook.drv' failed to build
error: 6 dependencies of derivation '/nix/store/2m5h0rm0cb2wdmah7zm9cqh0qphqlsv7-python3.10-pip-21.3.1.drv' failed to build
error: 6 dependencies of derivation '/nix/store/7rfksiljj6ywda1gmnyp0mziv16k4cpp-python3.10-wheel-0.37.1.drv' failed to build
error: 3 dependencies of derivation '/nix/store/f7mfvxfb15dfq2yprd1b13q25007yqvb-pip-build-hook.sh.drv' failed to build
error: 2 dependencies of derivation '/nix/store/k3anz22x2vhh038m4kn9g5lyzmr9ww4g-pip-install-hook.drv' failed to build
error: 3 dependencies of derivation '/nix/store/n24b2l3grax2hn25494whh0v7mhp6329-setuptools-setup-hook.drv' failed to build
error: 7 dependencies of derivation '/nix/store/cv8mmnv0r03b6r89720xc4jkhd2iskgq-python3.10-Cython-0.29.24.drv' failed to build
error: 8 dependencies of derivation '/nix/store/qh6qcgfyji10gqj55pld7j2k0cv1ghsx-python3.10-appdirs-1.4.4.drv' failed to build
error: 7 dependencies of derivation '/nix/store/c7ck1ccp0c47z65bp25798cf5n1qmx3r-python3.10-atomicwrites-1.4.0.drv' failed to build
error: 7 dependencies of derivation '/nix/store/4ng215mngqf9fvy5rc62l5658v9jwc7k-python3.10-attrs-21.4.0.drv' failed to build
error: 7 dependencies of derivation '/nix/store/4k6k5nmpcxyrk99bgdj3rdq60f97ibxd-python3.10-coverage-6.2.drv' failed to build
error: 7 dependencies of derivation '/nix/store/rn3bznvndsd6c1z5zj0g4ggzvlypn9l4-python3.10-distlib-0.3.4.drv' failed to build
error: 8 dependencies of derivation '/nix/store/mczl6q8imkm0iz59nbd7k80x2iz0wkr6-python3.10-docutils-0.17.1.drv' failed to build
error: 7 dependencies of derivation '/nix/store/s7cbwqfma709z11pnf5jbli41a6lliw5-python3.10-flit-core-3.6.0.drv' failed to build
error: 7 dependencies of derivation '/nix/store/1mr2ssnzbvf6svaqbzh95krfmgann754-python3.10-iniconfig-1.1.1.drv' failed to build
error: 7 dependencies of derivation '/nix/store/syzfgpbnmr4j4l2j8s83mf0rclw5i28w-python3.10-pbr-5.8.0.drv' failed to build
error: 7 dependencies of derivation '/nix/store/vjr9dmp4dwld6bmp612q00p5kn6km5hi-python3.10-psutil-5.9.0.drv' failed to build
error: 8 dependencies of derivation '/nix/store/s94ig36rvkl27gln30nsqdbfhhdvnxx2-python3.10-ptyprocess-0.7.0.drv' failed to build
error: 8 dependencies of derivation '/nix/store/jnsdrsplrf1j03a8j6iz4lx5m0ikwxbc-python3.10-pycodestyle-2.8.0.drv' failed to build
error: 7 dependencies of derivation '/nix/store/gbqp3712p8zikgxsakpbyf7vs4wx1gn3-python3.10-pyflakes-2.4.0.drv' failed to build
error: 8 dependencies of derivation '/nix/store/kj1ydgi4gjdsq777bxjx0wpwp2p6pxis-python3.10-pygame-2.1.2.drv' failed to build
error: 7 dependencies of derivation '/nix/store/7hb1s25kic1jq89n1fl5l5xw18sp83q7-python3.10-pyparsing-3.0.6.drv' failed to build
error: 7 dependencies of derivation '/nix/store/j40dkb4xm6was3irlf61gc6dy9jjfaxv-python3.10-six-1.16.0.drv' failed to build
error: 7 dependencies of derivation '/nix/store/3d7d9z4simfnrc9y2qsyqlpyv7g79zv7-python3.10-sortedcontainers-2.4.0.drv' failed to build
error: 7 dependencies of derivation '/nix/store/n3f04ibrcxbq8d1xhzjamsgpaszdb05g-python3.10-toml-0.10.2.drv' failed to build
error: 7 dependencies of derivation '/nix/store/clgc0is1j43cla09afmy2ymgxsmdipm5-python3.10-wcwidth-0.2.5.drv' failed to build
error: 8 dependencies of derivation '/nix/store/4qlymm4gq7zhsymhp6hl1x2d3v0d4s4f-python3.10-Pygments-2.11.2.drv' failed to build
error: 9 dependencies of derivation '/nix/store/anhp5nrmga4zfyav8fnrzn42rycxia7w-python3.10-hypothesis-6.35.0.drv' failed to build
error: 9 dependencies of derivation '/nix/store/jp96q0bw5hvd23r67fwhhdmwcaw07hxl-python3.10-mock-4.0.3.drv' failed to build
error: 8 dependencies of derivation '/nix/store/kwm4iqrsydg7h1q8h54wfkma8zwhfvzk-python3.10-nose-1.3.7.drv' failed to build
error: 9 dependencies of derivation '/nix/store/hgdzhw7idakkgz35081cl3b0jwj0w7qg-python3.10-packaging-21.3.drv' failed to build
error: 8 dependencies of derivation '/nix/store/qcajsjjxxrks69nlzdbzg6msrcpl6xl5-python3.10-pexpect-4.8.0.drv' failed to build
error: 8 dependencies of derivation '/nix/store/x5by3xx526iv310dilbrsh54h4262m6x-python3.10-rtmidi-python-0.2.2.drv' failed to build
error: 8 dependencies of derivation '/nix/store/n6hfcc4n2w91sc6j2bvd5f2xl6b3p9ai-python3.10-tomli-1.2.2.drv' failed to build
error: 8 dependencies of derivation '/nix/store/hqn7r8xcz0yxb7ndii9kpz7yya3d0wl7-python3.10-alabaster-0.7.12.drv' failed to build
error: 10 dependencies of derivation '/nix/store/4gzx6vfsd6p5yi7z6h9z3y6f6lhaxc5z-python3.10-more-itertools-8.12.0.drv' failed to build
error: 9 dependencies of derivation '/nix/store/zklhsqnj60zzpyj9wx18w08rslfyzlj3-python3.10-setuptools-scm-6.4.2.drv' failed to build
error: 8 dependencies of derivation '/nix/store/fjg9yzk1lxw2x2d5pzhqd5b45s1rbgq3-python3.10-backports-entry-points-selectable-1.1.1.drv' failed to build
error: 8 dependencies of derivation '/nix/store/bdirg2hsvmy3p7d5fshjjz7kf6j67f1i-python3.10-pluggy-1.0.0.drv' failed to build
error: 8 dependencies of derivation '/nix/store/6w6m3xrb2y6lxlyby2469xnwc9gnv1qj-python3.10-py-1.11.0.drv' failed to build
error: 9 dependencies of derivation '/nix/store/l56na8v24nw14vijk2pz6kz5n8ilma5b-python3.10-python-dateutil-2.8.2.drv' failed to build
error: 21 dependencies of derivation '/nix/store/8icmsbckjbch487yd55vbpyfbhn3rldw-python3.10-pytest-6.2.5.drv' failed to build
error: 2 dependencies of derivation '/nix/store/yfrl1a7n45i29hn0qsps95332qhj7q73-pytest-check-hook.drv' failed to build
error: 10 dependencies of derivation '/nix/store/bj7lha24w020kx2r2vfff6k03kidnfbx-python3.10-apipkg-2.1.0.drv' failed to build
error: 11 dependencies of derivation '/nix/store/dfwiwwpr4nhj74s418shyli3bk0b45kq-python3.10-flaky-3.7.0.drv' failed to build
error: 11 dependencies of derivation '/nix/store/7y3x1vhjf06cyzw4mn77gzb9sy5icm4y-python3.10-pytest-cov-3.0.0.drv' failed to build
error: 9 dependencies of derivation '/nix/store/3n43xmwvmddfcmwvdzimf1z59akrlvsz-python3.10-pytest-runner-5.3.1.drv' failed to build
error: 11 dependencies of derivation '/nix/store/i6gqiin4h29fp8b7wx36dfp02fnq40r9-python3.10-execnet-1.9.0.drv' failed to build
error: 9 dependencies of derivation '/nix/store/s3mz6cxpa6h5jmw3k7029rqzlvwsk8wi-python3.10-filelock-3.4.2.drv' failed to build
error: 10 dependencies of derivation '/nix/store/q9zbzhznpkv1hvvapw465hnfh9ycv6qc-python3.10-freezegun-1.1.0.drv' failed to build
error: 10 dependencies of derivation '/nix/store/pc93ybkxb11ljpl35hx3s5lhbqcbayji-python3.10-mccabe-0.6.1.drv' failed to build
error: 12 dependencies of derivation '/nix/store/x8sammxwa8gycvs14h2d6f6crymi07xn-python3.10-pytest-forked-1.4.0.drv' failed to build
error: 10 dependencies of derivation '/nix/store/vrlsxg0qm7qqpdh4ns90qy82jal3ydcr-python3.10-pytest-subtests-0.6.0.drv' failed to build
error: 12 dependencies of derivation '/nix/store/r2lfg1say2lqm3m3vixqp1dar6gwd6l1-python3.10-pytest-timeout-2.0.2.drv' failed to build
error: 13 dependencies of derivation '/nix/store/vd3jj9zsr6ba3mq1589al3w1fasyicy0-python3.10-flake8-4.0.1.drv' failed to build
error: 11 dependencies of derivation '/nix/store/52izv7jy0fgq3wn07bx327rrisqhp2ah-python3.10-pytest-freezegun-0.4.2.drv' failed to build
error: 15 dependencies of derivation '/nix/store/cmfaxpgn9yivxrg4vqsfkwy0gsqw7zcc-python3.10-pytest-xdist-2.5.0.drv' failed to build
error: 9 dependencies of derivation '/nix/store/qvmj21izcaj7aqncr202lz26cn3k58rl-python3.10-tzdata-2021.5.drv' failed to build
error: 14 dependencies of derivation '/nix/store/8f0cydhs5jfdbkbz64ya7ndrx5q2z1sy-python3.10-hypothesis-6.35.0.drv' failed to build
error: 13 dependencies of derivation '/nix/store/1bpmc7rrljcq5y7fkfzv56sb364nn5iz-python3.10-pytest-asyncio-0.17.2.drv' failed to build
error: 11 dependencies of derivation '/nix/store/4xybjg0brffzizj4nvh4hxgvlykyy349-python3.10-pytest-mock-3.6.1.drv' failed to build
error: 12 dependencies of derivation '/nix/store/2y5id5gdx6hzbsldp7bv8m16051q2dc1-python3.10-platformdirs-2.4.1.drv' failed to build
error: 20 dependencies of derivation '/nix/store/5k5y1xm1js9mz30lb7r02ql6y8ql8msy-python3.10-virtualenv-20.13.0.drv' failed to build
error: 15 dependencies of derivation '/nix/store/frm7pb364i7gn64isksklsk1nbgp8jin-python3.10-tox-3.24.5.drv' failed to build
error: 11 dependencies of derivation '/nix/store/4ib4zx3zb4dlm0hbc7d023sb2qvxynp2-python3.10-python-rtmidi-1.4.9.drv' failed to build
error: 12 dependencies of derivation '/nix/store/j1khndzhpkmsa3rvwfswmgym8glmvixj-python3.10-mido-1.2.10.drv' failed to build
error: 4 dependencies of derivation '/nix/store/8bfiarvrdr7wqiwzgpplai5bw930nyc3-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/160302

4 packages failed to build:
cantoolz python310Packages.mido python310Packages.python-rtmidi python310Packages.rtmidi-python

3 packages built:
python39Packages.mido python39Packages.python-rtmidi python39Packages.rtmidi-python

error: build log of '/nix/store/d61vkzhm1b8j67x93g031av4y33i60a8-cantoolz-3.7.0.drv' is not available
error: build log of '/nix/store/4v215wdz23li7r5qd6s081fgmvy063yq-cantoolz-3.7.0' is not available
error: build log of '/nix/store/j1khndzhpkmsa3rvwfswmgym8glmvixj-python3.10-mido-1.2.10.drv' is not available
error: build log of '/nix/store/j85snj31lslhd9d8w4hnmskyjhags6mg-python3.10-mido-1.2.10' is not available
error: build log of '/nix/store/4ib4zx3zb4dlm0hbc7d023sb2qvxynp2-python3.10-python-rtmidi-1.4.9.drv' is not available
error: build log of '/nix/store/9sjax2gs0kjh0ipdlfhhbfcswzrkbvln-python3.10-python-rtmidi-1.4.9' is not available
error: build log of '/nix/store/x5by3xx526iv310dilbrsh54h4262m6x-python3.10-rtmidi-python-0.2.2.drv' is not available
error: build log of '/nix/store/kaz6vv0p6i90271cvp31mil71a628mh1-python3.10-rtmidi-python-0.2.2' is not available
$ nix-shell /Users/abathur/.cache/nixpkgs-review/pr-160302/shell.nix
these 6 paths will be fetched (1.61 MiB download, 8.75 MiB unpacked):
  /nix/store/34apg7fbp8c6ppkfh5bzp0nbpacj2h27-bash-interactive-5.1-p12
  /nix/store/dil64k4f2ff0an9p57rvhpxyw5vl1qxk-bash-interactive-5.1-p12-man
  /nix/store/hpgwq0an0vrjdqvlgj8szcqsyn4m0mg4-readline-8.1p0
  /nix/store/mrvcsb49ak8fhf40jpc1r11vkbvqkind-bash-interactive-5.1-p12-info
  /nix/store/nsikv84v16n9dgmfnmpr5fc572nhfs1y-bash-interactive-5.1-p12-dev
  /nix/store/z7r4pl0q7kvqjgd87zc60jj4b4djhn4h-bash-interactive-5.1-p12-doc
copying path '/nix/store/z7r4pl0q7kvqjgd87zc60jj4b4djhn4h-bash-interactive-5.1-p12-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/mrvcsb49ak8fhf40jpc1r11vkbvqkind-bash-interactive-5.1-p12-info' from 'https://cache.nixos.org'...
copying path '/nix/store/dil64k4f2ff0an9p57rvhpxyw5vl1qxk-bash-interactive-5.1-p12-man' from 'https://cache.nixos.org'...
copying path '/nix/store/hpgwq0an0vrjdqvlgj8szcqsyn4m0mg4-readline-8.1p0' from 'https://cache.nixos.org'...
copying path '/nix/store/34apg7fbp8c6ppkfh5bzp0nbpacj2h27-bash-interactive-5.1-p12' from 'https://cache.nixos.org'...
copying path '/nix/store/nsikv84v16n9dgmfnmpr5fc572nhfs1y-bash-interactive-5.1-p12-dev' from 'https://cache.nixos.org'...
```
