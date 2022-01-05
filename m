From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Networkd containers
Date: Wed, 05 Jan 2022 20:11:32 +0000
Message-ID: <140669.c1006042876@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669#issuecomment-1006042876
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when running the command manually I get:
```
NIX_PATH=nixpkgs=/etc/nixos/nixpkgs nix-env -p /nix/var/nix/profiles/per-nspawn/name/system --arg config ./containers-next.nix -f /nix/store/8wypbk73d4x796x8wk5zvxr8vp185gsc-eval-container.nix --set --arg nixpkgs "<nixpkgs>" --show-trace
```
```bash
/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash ../libtool --tag=disable-static --mode=link gcc -o sudo conversation.o copy_file.o edit_open.o env_hooks.o exec.o exec_common.o exec_monitor.o exec_nopty.o exec_pty.o get_pty.o hooks.o limits.o load_plugins.o net_ifs.o parse_args.o preserve_fds.o signal.o sudo.o sudo_edit.o tcsetpgrp_nobg.o tgetpass.o ttyname.o utmp.o  preload.o -Wl,--enable-new-dtags -Wl,--allow-multiple-definition -Wl,-z,relro --tag=disable-shared -static  -Wc,-fPIE -pie -Wc,-fstack-protector-strong -lutil   ../lib/util/libsudo_util.la ../plugins/sudoers/sudoers.la
libtool: link: gcc -o sudo conversation.o copy_file.o edit_open.o env_hooks.o exec.o exec_common.o exec_monitor.o exec_nopty.o exec_pty.o get_pty.o hooks.o limits.o load_plugins.o net_ifs.o parse_args.o preserve_fds.o signal.o sudo.o sudo_edit.o tcsetpgrp_nobg.o tgetpass.o ttyname.o utmp.o preload.o -Wl,--enable-new-dtags -Wl,--allow-multiple-definition -Wl,-z -Wl,relro --tag=disable-shared -fPIE -pie -fstack-protector-strong  -lutil ../lib/util/.libs/libsudo_util.a ../plugins/sudoers/.libs/sudoers.a /nix/store/l22kn6ljd9hnq7y8vk333n963mg5fy6b-linux-pam-1.5.1/lib/libpam.so /build/sudo-1.9.7p2/lib/util/.libs/libsudo_util.a -lpthread -ldl -Wl,-rpath -Wl,/nix/store/l22kn6ljd9hnq7y8vk333n963mg5fy6b-linux-pam-1.5.1/lib -Wl,-rpath -Wl,/nix/store/l22kn6ljd9hnq7y8vk333n963mg5fy6b-linux-pam-1.5.1/lib
gcc: error: unrecognized command-line option '--tag=disable-shared'
make[1]: *** [Makefile:179: sudo] Error 1
make[1]: Leaving directory '/build/sudo-1.9.7p2/src'
make: *** [Makefile:108: all] Error 2
error: builder for '/nix/store/0xfg0hnxwrr0r3hypnb98wx0kw5g6xyr-sudo-1.9.7p2.drv' failed with exit code 2;
       last 10 log lines:
       > libtool: compile:  gcc -c -I../include -I.. -I. -I. -D_PATH_SUDO_CONF=\"/etc/sudo.conf\" -DLOCALEDIR=\"/nix/store/yg615xidy9kh6smh3w4x040z3fkzv9zz-sudo-1.9.7p2/share/locale\" -DZLIB_CONST -D_FORTIFY_SOURCE=2 -g -O2 -fvisibility=hidden -fstack-protector-strong ./sudo_noexec.c  -fPIC -DPIC -o .libs/sudo_noexec.o
       > /nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash ../libtool --tag=disable-static --mode=link gcc -Wl,--enable-new-dtags -Wl,--allow-multiple-definition -Wl,-z,relro  -Wc,-fstack-protector-strong -ldl -o sudo_noexec.la sudo_noexec.lo -module -avoid-version -rpath /nix/store/yg615xidy9kh6smh3w4x040z3fkzv9zz-sudo-1.9.7p2/libexec/sudo -shrext .so
       > libtool: link: gcc -shared  -fPIC -DPIC  .libs/sudo_noexec.o   -ldl  -Wl,--enable-new-dtags -Wl,--allow-multiple-definition -Wl,-z -Wl,relro -fstack-protector-strong   -Wl,-soname -Wl,sudo_noexec.so -o .libs/sudo_noexec.so
       > libtool: link: ( cd ".libs" && rm -f "sudo_noexec.la" && ln -s "../sudo_noexec.la" "sudo_noexec.la" )
       > /nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash ../libtool --tag=disable-static --mode=link gcc -o sudo conversation.o copy_file.o edit_open.o env_hooks.o exec.o exec_common.o exec_monitor.o exec_nopty.o exec_pty.o get_pty.o hooks.o limits.o load_plugins.o net_ifs.o parse_args.o preserve_fds.o signal.o sudo.o sudo_edit.o tcsetpgrp_nobg.o tgetpass.o ttyname.o utmp.o  preload.o -Wl,--enable-new-dtags -Wl,--allow-multiple-definition -Wl,-z,relro --tag=disable-shared -static  -Wc,-fPIE -pie -Wc,-fstack-protector-strong -lutil   ../lib/util/libsudo_util.la ../plugins/sudoers/sudoers.la
       > libtool: link: gcc -o sudo conversation.o copy_file.o edit_open.o env_hooks.o exec.o exec_common.o exec_monitor.o exec_nopty.o exec_pty.o get_pty.o hooks.o limits.o load_plugins.o net_ifs.o parse_args.o preserve_fds.o signal.o sudo.o sudo_edit.o tcsetpgrp_nobg.o tgetpass.o ttyname.o utmp.o preload.o -Wl,--enable-new-dtags -Wl,--allow-multiple-definition -Wl,-z -Wl,relro --tag=disable-shared -fPIE -pie -fstack-protector-strong  -lutil ../lib/util/.libs/libsudo_util.a ../plugins/sudoers/.libs/sudoers.a /nix/store/l22kn6ljd9hnq7y8vk333n963mg5fy6b-linux-pam-1.5.1/lib/libpam.so /build/sudo-1.9.7p2/lib/util/.libs/libsudo_util.a -lpthread -ldl -Wl,-rpath -Wl,/nix/store/l22kn6ljd9hnq7y8vk333n963mg5fy6b-linux-pam-1.5.1/lib -Wl,-rpath -Wl,/nix/store/l22kn6ljd9hnq7y8vk333n963mg5fy6b-linux-pam-1.5.1/lib
       > gcc: error: unrecognized command-line option '--tag=disable-shared'
       > make[1]: *** [Makefile:179: sudo] Error 1
       > make[1]: Leaving directory '/build/sudo-1.9.7p2/src'
       > make: *** [Makefile:108: all] Error 2
       For full logs, run 'nix log /nix/store/0xfg0hnxwrr0r3hypnb98wx0kw5g6xyr-sudo-1.9.7p2.drv'.
error: 1 dependencies of derivation '/nix/store/9xcc9jx2csnl498ammnqvsckp0hqq7ag-nixos-system-projektwahl-lit-22.05pre-git.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xkln4hddscbykgaxvg7k47f1qfpphkrf-final.drv' failed to build
```
