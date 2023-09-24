From: "jasondmoss" <jasondmoss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: yadm
Date: Sun, 24 Sep 2023 12:47:59 +0000
Message-ID: <257078.c1732563267@nixpkgs.nixlore.dev>
In-Reply-To: <257078@nixpkgs.nixlore.dev>
References: <257078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257078#issuecomment-1732563267
X-GitHub-Login: jasondmoss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I've run into this same issue with this morning's update.
```
§ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.4, NixOS, 23.11 (Tapir), 23.11pre527133.5ba549eafcf3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos"`
 - channels(me): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
================
```
§ nixos-rebuild switch
building Nix...
building the system configuration...
these 20 derivations will be built:
  /nix/store/38a0qzk2akwsc3pgkzxiz8blx314ypzg-firefox-119.0a1.en-US.linux-x86_64.tar.bz2.asc.drv
  /nix/store/wxkmim8kkmhiagkfli8h23l39fm7jfwd-firefox-119.0a1.en-US.linux-x86_64.tar.bz2.drv
  /nix/store/wc1qknmh9jz5hvqaxiq8ipdlmxz5f107-firefox-release-bin-unwrapped-119.0a1.drv
  /nix/store/2cas2w61bb0l5w428j7as1ylb2hmk36h-firefox-bin-119.0a1.drv
  /nix/store/mzca1wr9jrll1gwxgjblfs8n71qrmw8m-python2.7-oildev-unstable-2021-07-14.drv
  /nix/store/ari8af043m8lkrn8i597dbadj3qnlvq3-resholve-0.9.0.drv
  /nix/store/6fnfbvi87rqjid8ri9yzl3nwq77a8x3m-aaxtomp3-1.3.drv
  /nix/store/him4w9wjmqlmbsbznxvjmgdxss6yfp41-firefox-nightly.drv
  /nix/store/lfj29hswdlrq3qnxfnihjq38gifqnhv5-system-path.drv
  /nix/store/b8nxjxhqm4l679s0x043ksygx9yi89pm-dbus-1.drv
  /nix/store/7m9d8laaxd02b29xk2875qw82g1q0xjk-X-Restart-Triggers-dbus.drv
  /nix/store/2xglixap67b4893y7m2jbqd7636x1k8r-unit-dbus.service.drv
  /nix/store/bm81q8ksh6cngyyngficbnk0wrqrgjkw-user-units.drv
  /nix/store/6hbqwgg6b4savbpdlg2hc66bzxkr8lih-unit-accounts-daemon.service.drv
  /nix/store/j5s5i98wyz96p27igic8zi53g9zin7is-unit-dbus.service.drv
  /nix/store/yn7hqpb8vhc2rfm67qp0p1cs6li5fnjv-X-Restart-Triggers-polkit.drv
  /nix/store/qdg1cjaj6bfp4yrd4g89ywcws31zkr59-unit-polkit.service.drv
  /nix/store/kp03ki652hsz500inn3bsarhxhrx0awf-system-units.drv
  /nix/store/31ydxy4392h3xxgmvlribsdyh62863ps-etc.drv
  /nix/store/vd389xa8ikbyx2ysc1s4ir7n4c6p23n1-nixos-system-atreides-23.11pre527911.e35dcc04a385.drv
building '/nix/store/mzca1wr9jrll1gwxgjblfs8n71qrmw8m-python2.7-oildev-unstable-2021-07-14.drv'...
building '/nix/store/38a0qzk2akwsc3pgkzxiz8blx314ypzg-firefox-119.0a1.en-US.linux-x86_64.tar.bz2.asc.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-catch-conflicts-hook.sh
Sourcing setuptools-check-hook
Using setuptoolsCheckPhase
unpacking sources
unpacking source archive /nix/store/kv6mkan2wdr2a6nwbm5v69wqbccbj5f3-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/vendor/typing.py
patching sources
applying patch /nix/store/81a1hd0zkhamf08s6xy9ks4ygyknxgws-source/0001-add_setup_py.patch
patching file setup.py
applying patch /nix/store/81a1hd0zkhamf08s6xy9ks4ygyknxgws-source/0002-add_MANIFEST_in.patch
patching file MANIFEST.in
applying patch /nix/store/81a1hd0zkhamf08s6xy9ks4ygyknxgws-source/0004-disable-internal-py-yajl-for-nix-built.patch
patching file build/py.sh
applying patch /nix/store/81a1hd0zkhamf08s6xy9ks4ygyknxgws-source/0006-disable_failing_libc_tests.patch
patching file pyext/libc_test.py
applying patch /nix/store/81a1hd0zkhamf08s6xy9ks4ygyknxgws-source/0007-namespace_via_init.patch
patching file __init__.py
applying patch /nix/store/81a1hd0zkhamf08s6xy9ks4ygyknxgws-source/0009-avoid_nix_arch64_darwin_toolchain_bug.patch
patching file configure
Hunk #1 succeeded at 158 (offset 2 lines).
applying patch /nix/store/81a1hd0zkhamf08s6xy9ks4ygyknxgws-source/0010-disable-line-input.patch
patching file build/py.sh
applying patch /nix/store/81a1hd0zkhamf08s6xy9ks4ygyknxgws-source/0011-disable-fanos.patch
patching file build/py.sh
Hunk #1 succeeded at 408 with fuzz 1.
applying patch /nix/store/81a1hd0zkhamf08s6xy9ks4ygyknxgws-source/0012-disable-doc-cmark.patch
patching file build/py.sh
patching script interpreter paths in asdl build core doctools frontend pyext oil_lang
asdl/old.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/vqvj60h076bhqj6977caz0pfxs6543nb-bash-5.2-p15/bin/bash"
asdl/examples/typed_arith_parse_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
asdl/examples/typed_demo.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
asdl/examples/typed_arith_parse.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
asdl/format_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
asdl/asdl_main.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
asdl/front_end_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
asdl/TEST.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/vqvj60h076bhqj6977caz0pfxs6543nb-bash-5.2-p15/bin/bash"
asdl/gen_python_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
build/ovm-actions.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/vqvj60h076bhqj6977caz0pfxs6543nb-bash-5.2-p15/bin/bash"
build/cpython-defs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/vqvj60h076bhqj6977caz0pfxs6543nb-bash-5.2-p15/bin/bash"
build/clean.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/vqvj60h076bhqj6977caz0pfxs6543nb-bash-5.2-p15/bin/bash"
build/testdata/hello.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python"
build/testdata/future_import.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python"
build/cpython_defs.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
build/py.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/vqvj60h076bhqj6977caz0pfxs6543nb-bash-5.2-p15/bin/bash"
build/ninja_main.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
build/ninja-rules-cpp.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/vqvj60h076bhqj6977caz0pfxs6543nb-bash-5.2-p15/bin/bash"
build/dynamic-deps.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/vqvj60h076bhqj6977caz0pfxs6543nb-bash-5.2-p15/bin/bash"
build/ninja_lib_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
build/old-ovm-test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/vqvj60h076bhqj6977caz0pfxs6543nb-bash-5.2-p15/bin/bash"
build/dynamic_deps_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
build/py.sh.orig: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/vqvj60h076bhqj6977caz0pfxs6543nb-bash-5.2-p15/bin/bash"
build/doc.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/vqvj60h076bhqj6977caz0pfxs6543nb-bash-5.2-p15/bin/bash"
build/c_module_srcs.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
build/ninja-rules-py.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/vqvj60h076bhqj6977caz0pfxs6543nb-bash-5.2-p15/bin/bash"
build/ovm-compile.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/vqvj60h076bhqj6977caz0pfxs6543nb-bash-5.2-p15/bin/bash"
build/native.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/vqvj60h076bhqj6977caz0pfxs6543nb-bash-5.2-p15/bin/bash"
build/dev.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/vqvj60h076bhqj6977caz0pfxs6543nb-bash-5.2-p15/bin/bash"
build/make_zip.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
build/cpp.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/vqvj60h076bhqj6977caz0pfxs6543nb-bash-5.2-p15/bin/bash"
build/c_module_toc.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
core/util_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
core/process_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
core/comp_ui_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
core/optview_gen.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
core/completion_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
core/state_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"

trying https://archive.mozilla.org/pub/firefox/nightly/2023/09/2023-09-24-09-24-10-mozilla-central/firefox-119.0a1.en-US.linux-x86_64.tar.bz2.asc
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
core/ui_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
core/pyutil_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
core/alloc_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
core/completion.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
core/test_lib.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
core/TEST.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/vqvj60h076bhqj6977caz0pfxs6543nb-bash-5.2-p15/bin/bash"
core/property_tests.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
doctools/cmark_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
doctools/make_help_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
doctools/cmark.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
doctools/oil_doc.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
doctools/spelling.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
doctools/spelling.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/vqvj60h076bhqj6977caz0pfxs6543nb-bash-5.2-p15/bin/bash"
doctools/make_help.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
doctools/split_doc_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
doctools/oil_doc_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
doctools/cmark.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/vqvj60h076bhqj6977caz0pfxs6543nb-bash-5.2-p15/bin/bash"
doctools/split_doc.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
doctools/html_head.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
doctools/lint.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/vqvj60h076bhqj6977caz0pfxs6543nb-bash-5.2-p15/bin/bash"
doctools/spelling_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
frontend/lexer_gen.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
frontend/reader_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
frontend/flag_gen.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
frontend/signal_gen.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
frontend/args_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
100   833  100   833    0     0   5285      0 --:--:-- --:--:-- --:--:--  5305
building '/nix/store/wxkmim8kkmhiagkfli8h23l39fm7jfwd-firefox-119.0a1.en-US.linux-x86_64.tar.bz2.drv'...
frontend/id_kind_def_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
frontend/lexer_gen_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
frontend/lexer_def_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
frontend/lexer_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
frontend/match_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
frontend/consts_gen.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
frontend/TEST.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/vqvj60h076bhqj6977caz0pfxs6543nb-bash-5.2-p15/bin/bash"
frontend/option_gen.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
frontend/id_kind_def.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
pyext/setup_fanos.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
pyext/posix_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
pyext/fanos_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
pyext/fastlex_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
pyext/setup_libc.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
pyext/libc_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
pyext/setup_posix.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
pyext/setup_line_input.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
pyext/line_input_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
pyext/setup_fastlex.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
oil_lang/run.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/vqvj60h076bhqj6977caz0pfxs6543nb-bash-5.2-p15/bin/bash"
oil_lang/objects_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
oil_lang/grammar_gen.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
oil_lang/builtin_oil_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
oil_lang/expr_parse_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/bin/python2"
updateAutotoolsGnuConfigScriptsPhase
configuring
fixing libtool script ./benchmarks/testdata/ltmain.sh
configure flags: --prefix=/nix/store/34rh01h71f7qygm7v3bws490glbwg7qg-python2.7-oildev-unstable-2021-07-14 --bindir=/nix/store/34rh01h71f7qygm7v3bws490glbwg7qg-python2.7-oildev-unstable-2021-07-14/bin --sbindir=/nix/store/34rh01h71f7qygm7v3bws490glbwg7qg-python2.7-oildev-unstable-2021-07-14/sbin --includedir=/nix/store/34rh01h71f7qygm7v3bws490glbwg7qg-python2.7-oildev-unstable-2021-07-14/include --oldincludedir=/nix/store/34rh01h71f7qygm7v3bws490glbwg7qg-python2.7-oildev-unstable-2021-07-14/include --mandir=/nix/store/34rh01h71f7qygm7v3bws490glbwg7qg-python2.7-oildev-unstable-2021-07-14/share/man --infodir=/nix/store/34rh01h71f7qygm7v3bws490glbwg7qg-python2.7-oildev-unstable-2021-07-14/share/info --docdir=/nix/store/34rh01h71f7qygm7v3bws490glbwg7qg-python2.7-oildev-unstable-2021-07-14/share/doc/python2.7-oildev-unstable --libdir=/nix/store/34rh01h71f7qygm7v3bws490glbwg7qg-python2.7-oildev-unstable-2021-07-14/lib --libexecdir=/nix/store/34rh01h71f7qygm7v3bws490glbwg7qg-python2.7-oildev-unstable-2021-07-14/libexec --localedir=/nix/store/34rh01h71f7qygm7v3bws490glbwg7qg-python2.7-oildev-unstable-2021-07-14/share/locale --without-readline
./configure INFO: Argument '--bindir=/nix/store/34rh01h71f7qygm7v3bws490glbwg7qg-python2.7-oildev-unstable-2021-07-14/bin' not used by this configure script
./configure INFO: Argument '--sbindir=/nix/store/34rh01h71f7qygm7v3bws490glbwg7qg-python2.7-oildev-unstable-2021-07-14/sbin' not used by this configure script
./configure INFO: Argument '--includedir=/nix/store/34rh01h71f7qygm7v3bws490glbwg7qg-python2.7-oildev-unstable-2021-07-14/include' not used by this configure script
./configure INFO: Argument '--oldincludedir=/nix/store/34rh01h71f7qygm7v3bws490glbwg7qg-python2.7-oildev-unstable-2021-07-14/include' not used by this configure script
./configure INFO: Argument '--mandir=/nix/store/34rh01h71f7qygm7v3bws490glbwg7qg-python2.7-oildev-unstable-2021-07-14/share/man' not used by this configure script
./configure INFO: Argument '--infodir=/nix/store/34rh01h71f7qygm7v3bws490glbwg7qg-python2.7-oildev-unstable-2021-07-14/share/info' not used by this configure script
./configure INFO: Argument '--docdir=/nix/store/34rh01h71f7qygm7v3bws490glbwg7qg-python2.7-oildev-unstable-2021-07-14/share/doc/python2.7-oildev-unstable' not used by this configure script
./configure INFO: Argument '--libdir=/nix/store/34rh01h71f7qygm7v3bws490glbwg7qg-python2.7-oildev-unstable-2021-07-14/lib' not used by this configure script
./configure INFO: Argument '--libexecdir=/nix/store/34rh01h71f7qygm7v3bws490glbwg7qg-python2.7-oildev-unstable-2021-07-14/libexec' not used by this configure script
./configure INFO: Argument '--localedir=/nix/store/34rh01h71f7qygm7v3bws490glbwg7qg-python2.7-oildev-unstable-2021-07-14/share/locale' not used by this configure script
./configure: Wrote _build/detected-cpp-config.h

trying https://archive.mozilla.org/pub/firefox/nightly/2023/09/2023-09-24-09-24-10-mozilla-central/firefox-119.0a1.en-US.linux-x86_64.tar.bz2
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
./configure: Wrote _build/detected-config.sh and _build/detected-config.h
building
Executing setuptoolsBuildPhase
Removing _devbuild/gen/*
asdl/hnode.asdl -> (asdl_main) -> _devbuild/gen/hnode_asdl.py
frontend/types.asdl -> (asdl_main) -> _devbuild/gen/types_asdl.py
core/runtime.asdl -> (asdl_main) -> _devbuild/gen/runtime_asdl.py
tools/find/find.asdl -> (asdl_main) -> _devbuild/gen/find_asdl.py
  (frontend/consts_gen) -> _devbuild/gen/id_kind_asdl.py
  (frontend/consts_gen) -> _devbuild/gen/id_kind.py
  (frontend/option_gen) -> _devbuild/gen/option_asdl.py
  (frontend/flag_gen) -> _devbuild/gen/arg_types.py
frontend/syntax.asdl -> (asdl_main) -> _devbuild/gen/syntax_asdl.py
mycpp/examples/expr.asdl -> (asdl_main) -> _devbuild/gen/expr_asdl.py
asdl/examples/demo_lib.asdl -> (asdl_main) -> _devbuild/gen/demo_lib_asdl.py
asdl/examples/typed_demo.asdl -> (asdl_main) -> _devbuild/gen/typed_demo_asdl.py
asdl/examples/shared_variant.asdl -> (asdl_main) -> _devbuild/gen/shared_variant_asdl.py
asdl/examples/typed_arith.asdl -> (asdl_main) -> _devbuild/gen/typed_arith_asdl.py
oil_lang/grammar.pgen2 -> (oil_lang/grammar_gen) -> _devbuild/gen/grammar{.marshal,_nt.py}
tools/find/find.pgen2 -> (oil_lang/grammar_gen) -> _devbuild/gen/find{.marshal,_nt.py}
mycpp/examples/arith.pgen2 -> (oil_lang/grammar_gen) -> _devbuild/gen/arith{.marshal,_nt.py}
  (pyext/setup_libc.py) -> libc.so
In file included from /nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/include/python2.7/Python.h:8,
                 from pyext/libc.c:22:
/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/include/python2.7/pyconfig.h:1288: warning: "_POSIX_C_SOURCE" redefined
 1288 | #define _POSIX_C_SOURCE 200112L
      |
In file included from /nix/store/4lap45ifj50lp980id60fnbvs81yj9lr-glibc-2.37-8-dev/include/bits/libc-header-start.h:33,
                 from /nix/store/4lap45ifj50lp980id60fnbvs81yj9lr-glibc-2.37-8-dev/include/stdio.h:27,
                 from pyext/libc.c:12:
/nix/store/4lap45ifj50lp980id60fnbvs81yj9lr-glibc-2.37-8-dev/include/features.h:291: note: this is the location of the previous definition
  291 | # define _POSIX_C_SOURCE        200809L
      |
/nix/store/gdw791gj8wfbj6wrrsy82vw4wzn2ag82-python-2.7.18.7/include/python2.7/pyconfig.h:1307: warning: "_XOPEN_SOURCE" redefined
 1307 | #define _XOPEN_SOURCE 600
      |
/nix/store/4lap45ifj50lp980id60fnbvs81yj9lr-glibc-2.37-8-dev/include/features.h:215: note: this is the location of the previous definition
  215 | # define _XOPEN_SOURCE  700
      |
OK _test/unit/pyext/libc_test.py.log
  (pyext/setup_posix.py) -> posix_.so
100 85.7M  100 85.7M    0     0  29.2M      0  0:00:02  0:00:02 --:--:-- 29.2M
pyext/posixmodule.c: In function ‘posix_close_’:
pyext/posixmodule.c:1985:10: warning: implicit declaration of function ‘_PyVerify_fd’ [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
 1985 |     if (!_PyVerify_fd(fd))
      |          ^~~~~~~~~~~~
gpgv: Signature made Sun Sep 24 11:32:39 2023 UTC
gpgv:                using RSA key ADD7079479700DCADFDD5337E36D3B13F3D93274
gpgv: Good signature from "Mozilla Software Releases <release@mozilla.com>"
building '/nix/store/wc1qknmh9jz5hvqaxiq8ipdlmxz5f107-firefox-release-bin-unwrapped-119.0a1.drv'...
FATAL: FAIL _test/unit/pyext/posix_test.py.log
/nix/store/vr6wwdxkmyy44sg0gwxi10b8fc5zhwz0-stdenv-linux/setup: line 144: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/mzca1wr9jrll1gwxgjblfs8n71qrmw8m-python2.7-oildev-unstable-2021-07-14.drv' failed with exit code 1;
       last 10 log lines:
       >   215 | # define _XOPEN_SOURCE  700
       >       |
       > OK _test/unit/pyext/libc_test.py.log
       >   (pyext/setup_posix.py) -> posix_.so
       > pyext/posixmodule.c: In function ‘posix_close_’:
       > pyext/posixmodule.c:1985:10: warning: implicit declaration of function ‘_PyVerify_fd’ [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
       >  1985 |     if (!_PyVerify_fd(fd))
       >       |          ^~~~~~~~~~~~
       > FATAL: FAIL _test/unit/pyext/posix_test.py.log
       > /nix/store/vr6wwdxkmyy44sg0gwxi10b8fc5zhwz0-stdenv-linux/setup: line 144: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/mzca1wr9jrll1gwxgjblfs8n71qrmw8m-python2.7-oildev-unstable-2021-07-14.drv'.
error: 1 dependencies of derivation '/nix/store/ari8af043m8lkrn8i597dbadj3qnlvq3-resholve-0.9.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6fnfbvi87rqjid8ri9yzl3nwq77a8x3m-aaxtomp3-1.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lfj29hswdlrq3qnxfnihjq38gifqnhv5-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vd389xa8ikbyx2ysc1s4ir7n4c6p23n1-nixos-system-atreides-23.11pre527911.e35dcc04a385.drv' failed to build
```
