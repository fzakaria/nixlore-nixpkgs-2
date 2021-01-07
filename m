From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsMusl.gdb fails to build
Date: Thu, 07 Jan 2021 17:24:56 +0000
Message-ID: <108697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108697
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is on top of https://github.com/NixOS/nixpkgs/pull/108693, to get that far, but now `nix-build -A pkgsMusl.gdb` fails. The log is longish, I _think_ the relevant piece is

```
…
  CXX    tracepoint.o
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../bfd -DBINDIR=\"/nix/store/yzl55fghixw1bjp0vnzzc5ybrzrnxp5n-gdb-10.1/bin\" -DLIBDIR=\"/nix/store/yzl55fghixw1bjp0vnzzc5ybrzrnxp5n-gdb-10.1/lib\" -I. -I../../bfd -I../../bfd/../include -DHAVE_all_vecs -I./../intl -W -Wall -Wstrict-prototypes -Wmissing-prototypes -Wshadow -Wstack-usage=262144 -g -O2 -MT cpu-alpha.lo -MD -MP -MF .deps/cpu-alpha.Tpo -c ../../bfd/cpu-alpha.c -o cpu-alpha.o
mv -f .deps/cpu-alpha.Tpo .deps/cpu-alpha.Plo
mv -f .deps/wasm-module.Tpo .deps/wasm-module.Plo
  CXXLD  libinproctrace.so
  CXXLD  gdbreplay
/nix/store/4myad8z0vxh7jad8h7lwy90b871ldn48-binutils-2.34/bin/ld: ax-ipa.o: in function `ax_printf(unsigned long, unsigned long, char const*, int, unsigned long*) [clone .constprop.0]':
/tmp/nix-build-gdb-10.1.drv-0/gdb-10.1/_build/gdbserver/../../gdbserver/ax.cc:928: undefined reference to `libintl_gettext'
/nix/store/4myad8z0vxh7jad8h7lwy90b871ldn48-binutils-2.34/bin/ld: /tmp/nix-build-gdb-10.1.drv-0/gdb-10.1/_build/gdbserver/../../gdbserver/ax.cc:837: undefined reference to `libintl_gettext'
/nix/store/4myad8z0vxh7jad8h7lwy90b871ldn48-binutils-2.34/bin/ld: /tmp/nix-build-gdb-10.1.drv-0/gdb-10.1/_build/gdbserver/../../gdbserver/ax.cc:889: undefined reference to `libintl_gettext'
/nix/store/4myad8z0vxh7jad8h7lwy90b871ldn48-binutils-2.34/bin/ld: ax-ipa.o: in function `gdb_eval_agent_expr(eval_agent_expr_context*, agent_expr*, unsigned long*)':
/tmp/nix-build-gdb-10.1.drv-0/gdb-10.1/_build/gdbserver/../../gdbserver/ax.cc:1334: undefined reference to `libintl_gettext'
/nix/store/4myad8z0vxh7jad8h7lwy90b871ldn48-binutils-2.34/bin/ld: gdbsupport/common-utils-ipa.o: in function `xstrvprintf(char const*, __va_list_tag*)':
/tmp/nix-build-gdb-10.1.drv-0/gdb-10.1/_build/gdbserver/../../gdbserver/../gdbsupport/common-utils.cc:57: undefined reference to `libintl_gettext'
/nix/store/4myad8z0vxh7jad8h7lwy90b871ldn48-binutils-2.34/bin/ld: gdbsupport/common-utils-ipa.o:/tmp/nix-build-gdb-10.1.drv-0/gdb-10.1/_build/gdbserver/../../gdbserver/../gdbsupport/common-utils.cc:57: more undefined references to `libintl_gettext' follow
/nix/store/7yqxzhp3rkvz04r8w6bd45k2p9vfdidw-bash-4.4-p23/bin/bash ./libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../../bfd  -DBINDIR='"/nix/store/yzl55fghixw1bjp0vnzzc5ybrzrnxp5n-gdb-10.1/bin"' -DLIBDIR='"/nix/store/yzl55fghixw1bjp0vnzzc5ybrzrnxp5n-gdb-10.1/lib"' -I. -I../../bfd -I../../bfd/../include  -DHAVE_all_vecs -I./../intl  -W -Wall -Wstrict-prototypes -Wmissing-prototypes -Wshadow -Wstack-usage=262144  -g -O2 -MT cpu-arc.lo -MD -MP -MF .deps/cpu-arc.Tpo -c -o cpu-arc.lo ../../bfd/cpu-arc.c
  CXX    thread-db.o
collect2: error: ld returned 1 exit status
make[2]: *** [Makefile:389: libinproctrace.so] Error 1
make[2]: *** Waiting for unfinished jobs....
…
```

Hard to bisect, because of other issues with `coreutils` and `linux-pam` shadowing this one…

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108697
