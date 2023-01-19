From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kitty 0.26.5 fails to build on 6dccdc45
Date: Thu, 19 Jan 2023 09:55:57 +0000
Message-ID: <211552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211552
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kitty terminal fails to build on (as of writing) [ latest unstable](6dccdc458512abce8d19f74195bb20fdb067df50)

### Build log
```
======================================================================
FAIL: test_bash_integration (kitty_tests.shell_integration.ShellIntegration)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/kitty/launcher/../../kitty_tests/shell_integration.py", line 372, in test_bash_integration
    self.ae(env.get('ES'), 'a\n `b` c\n$d', f'Screen contents: {pty.screen_contents()!r}')
    env = {'BASH_SILENCE_DEPRECATION_WARNING': '1', 'KITTY_INSTALLATION_DIR': '/build/source', 'LANG': 'C.UTF-8', 'PATH': '/build/source/kitty/launcher:/nix/store/abax98471z8fshv4b9p46bkh3lxmpy0z-python3-3.10.9/bin:/nix/store/dd2rhr1bb1f8rin2cv992fs9a9y4hjy2-ncurses-6.3-p20220507-dev/bin:/nix/store/v94mvmxwak89z8y1ijv1nhzp4j3h9jxm-ncurses-6.3-p20220507/bin:/nix/store/5cip8xpjb9g10nwyzyslxpck3anc4r4h-pkg-config-wrapper-0.29.2/bin:/nix/store/479m0ybl0hnni72wlkgsd2vmi2q2z22s-python3.10-sphinx-5.3.0/bin:/nix/store/cyl22pr3mfpyfsl0gzhmikmh79cjqa04-python3.10-babel-2.11.0/bin:/nix/store/g5i0zcaj9yacy45yvz3hiqfj9g1pv98x-python3.10-pygments-2.13.0/bin:/nix/store/a6k7zznfsa38q9jwb71x00wv8gxbp8yf-python3.10-docutils-0.19/bin:/nix/store/ly0fa35r8iwlp2fzifwx6hqqrsh6il95-python3.10-charset-normalizer-3.0.1/bin:/nix/store/vyrn1kd7f1mlpx7h9xzignwdn7c1s1ah-python3.10-pbr-5.11.0/bin:/nix/store/559h0sp3519j983h3x36bp55h6ck56sz-python3.10-chardet-5.1.0/bin:/nix/store/38db4p333ibll7r1v151yc5f6ms1fr00-bash-interactive-5.2-p15/bin:/nix/store/jnwmmycj1g3lgf7m5rh6a9blw3jbfifz-zsh-5.9/bin:/nix/store/xc5h1ff4hh1pcb84zcmm98d0k3lzvh12-fish-3.6.0/bin:/nix/store/r1lybmy0jzjsfcmbg24h26aknbgpfvad-coreutils-9.1/bin:/nix/store/qrqwd1ji31vmas9gax819j11w5ickgz1-gnugrep-3.7/bin:/nix/store/4cjf65g6bacv9f279j5mv04iapzjx6m6-gnused-4.9/bin:/nix/store/wsj4cqhzxi639lvywzak26853974wkjj-groff-1.22.4/bin:/nix/store/n162rpxjvh57qgmpdj90sg4b9f59k0sr-gettext-0.21/bin:/nix/store/qjzkywfhndri8fqdzd2ddfd9ndbjap56-man-db-2.11.1/bin:/nix/store/mhq6vmzb6w1q5kicv91x9ywqb57fb2x2-patchelf-0.15.0/bin:/nix/store/iiq295j1z4q1sxmdbrl2j8ma3l5ns4wr-gcc-wrapper-11.3.0/bin:/nix/store/z1yw9cw97bcdfmxz5wk7j1bycw42r1mw-gcc-11.3.0/bin:/nix/store/117vi3xd5nm0ai52clm4w6ni9bdzixnm-glibc-2.35-224-bin/bin:/nix/store/7xs3mva2z3z4hf48mh6d5alcin52qbm9-binutils-wrapper-2.39/bin:/nix/store/178vvank67pg2ckr5ic5gmdkm3ri72f3-binutils-2.39/bin:/nix/store/r1lybmy0jzjsfcmbg24h26aknbgpfvad-coreutils-9.1/bin:/nix/store/mlvjrnjdjj7p2dnsayy848yk7djgd5xk-findutils-4.9.0/bin:/nix/store/b73ppzd6pcq3a8znjqjs5ivfdcxgz0rb-diffutils-3.8/bin:/nix/store/4cjf65g6bacv9f279j5mv04iapzjx6m6-gnused-4.9/bin:/nix/store/qrqwd1ji31vmas9gax819j11w5ickgz1-gnugrep-3.7/bin:/nix/store/ycw1sij5z1kjcxdclz7gqlnf9hdxchlb-gawk-5.2.1/bin:/nix/store/g4qrlj5kr7iwcr81jsm1p55vk0z9rh0z-gnutar-1.34/bin:/nix/store/hcy4vanjxs86cynwn98hcagqyj3ihns4-gzip-1.12/bin:/nix/store/phwcwazlcabg1v6wwrdv6gr5mh2r3ld8-bzip2-1.0.8-bin/bin:/nix/store/2dpp3axxcm5w276xb4hmqgxf5whw8nrm-gnumake-4.4/bin:/nix/store/pj1hnyxhcsw1krmhnbb9rjvqssbzliw8-bash-5.2-p15/bin:/nix/store/7nplxyjihfwhaw0cmrxwlfrq4xkbbz83-patch-2.7.6/bin:/nix/store/p3zp8ymx8rzc3q25jskg4hzz0kr5lyi1-xz-5.4.0-bin/bin:/nix/store/qn0xz86az3rcqfpfrcxhjiyp8s169792-file-5.43/bin', 'PYTHONDONTWRITEBYTECODE': '1', 'TERM': 'xterm-kitty', 'TERMINFO': '/build/source/terminfo'}
    ps1 = 'line1\nprompt> '
    pty = <kitty_tests.PTY object at 0x7ffff7548250>
    q = '/build/tmpjss56vrb/testing-cwd-notification-🐱'
    redrawn = <function ShellIntegration.test_bash_integration.<locals>.redrawn at 0x7fffeb9c3250>
    run_test = <function ShellIntegration.test_bash_integration.<locals>.run_test at 0x7fffeb9c92d0>
    self = <kitty_tests.shell_integration.ShellIntegration testMethod=test_bash_integration>
    setup_env = <function ShellIntegration.test_bash_integration.<locals>.setup_env at 0x7ffff5e8a8c0>
AssertionError: None != 'a\n `b` c\n$d' : Screen contents: '[bash.bashrc]\nclone-in-kitty\nline1\nprompt> clone-in-kitty\nline1\nprompt> '

----------------------------------------------------------------------
Ran 140 tests in 13.127s

FAILED (failures=1, skipped=3)
make: *** [Makefile:16: test] Error 1
error: builder for '/nix/store/dmdg0nzizw56p7j64vr67yc741cw22ph-kitty-0.26.5.drv' failed with exit code 2;
       last 10 log lines:
       >     run_test = <function ShellIntegration.test_bash_integration.<locals>.run_test at 0x7fffeaac12d0>
       >     self = <kitty_tests.shell_integration.ShellIntegration testMethod=test_bash_integration>
       >     setup_env = <function ShellIntegration.test_bash_integration.<locals>.setup_env at 0x7ffff5e8a8c0>
       > AssertionError: None != 'a\n `b` c\n$d' : Screen contents: '[bash.bashrc]\nclone-in-kitty\nline1\nprompt> clone-in-kitty\nline1\nprompt> '
       >
       > ----------------------------------------------------------------------
       > Ran 140 tests in 25.006s
       >
       > FAILED (failures=1, skipped=3)
       > make: *** [Makefile:16: test] Error 1
       For full logs, run 'nix log /nix/store/dmdg0nzizw56p7j64vr67yc741cw22ph-kitty-0.26.5.drv'.
```
### Notify maintainers
@tex  @rvolosatovs  @Luflosi

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.86, NixOS, 23.05 (Stoat), 23.05.20230105.a518c77`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(jan): `"nixos"`
 - channels(root): `"nix-ld, nixos, nixos2111-21.11, unstable"`
 - nixpkgs: `/nix/store/bkxnsyy1bdr7rl2ll5icc10crspwqqxj-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211552
