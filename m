From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] rewrite autoPatchelfHook in python
Date: Wed, 22 Dec 2021 06:06:04 +0000
Message-ID: <149731.c999311060@nixpkgs.nixlore.dev>
In-Reply-To: <149731@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731#issuecomment-999311060
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most reverse deps failed to build
Example log of 1password
https://termbin.com/fvs5
```log
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/h5h0j1cmfbngd64wp25ngw65zf0c0r1m-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
no Makefile, doing nothing
@nix { "action": "setPhase", "phase": "installPhase" }
installing
@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fm04jy2csjav9wvwzcfr53s6wfbdp5kq-1password-1.12.2
shrinking /nix/store/fm04jy2csjav9wvwzcfr53s6wfbdp5kq-1password-1.12.2/bin/op
strip is /nix/store/xiq6j4jsyj351p8q3yw9cg1hdqp9m685-gcc-wrapper-10.3.0/bin/strip
stripping (with command strip and flags -S) in /nix/store/fm04jy2csjav9wvwzcfr53s6wfbdp5kq-1password-1.12.2/bin 
patching script interpreter paths in /nix/store/fm04jy2csjav9wvwzcfr53s6wfbdp5kq-1password-1.12.2
checking for references to /build/ in /nix/store/fm04jy2csjav9wvwzcfr53s6wfbdp5kq-1password-1.12.2...
automatically fixing dependencies for ELF files
{'ignoreMissing': False,
 'libs': [PosixPath('/nix/store/cz8pz8h26z4xab7asqnpds3mq50kr2vy-auto-patchelf-py-hook/lib'),
          PosixPath('/nix/store/pjba17qx8vh7dln8m5vnkqdbbjahvg9b-patchelf-0.13/lib'),
          PosixPath('/nix/store/59jmzisg8fkm9c125fw384dqq1np602l-move-docs.sh/lib'),
          PosixPath('/nix/store/kxw6q8v6isaqjm702d71n2421cxamq68-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/bkxq1nfi6grmww5756ynr1aph7w04lkk-strip.sh/lib'),
          PosixPath('/nix/store/bnj8d7mvbkg3vdb07yz74yhl3g107qq5-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/8zxndz5ag0p6s526c2xyllhk1nrn4c3i-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/c8n9kcdddp9np665xz6ri61b383nxvz8-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/1i5y55x4b4m9qkx5dqbmr1r6bvrqbanw-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/wlwcf1nw2b21m4gghj70hbg1v7x53ld8-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/xiq6j4jsyj351p8q3yw9cg1hdqp9m685-gcc-wrapper-10.3.0/lib'),
          PosixPath('/nix/store/v7w0pspwq8r2b7k2sndxq3db843z7xm5-binutils-wrapper-2.35.2/lib'),
          PosixPath('/nix/store/cz8pz8h26z4xab7asqnpds3mq50kr2vy-auto-patchelf-py-hook/lib'),
          PosixPath('/nix/store/pjba17qx8vh7dln8m5vnkqdbbjahvg9b-patchelf-0.13/lib'),
          PosixPath('/nix/store/59jmzisg8fkm9c125fw384dqq1np602l-move-docs.sh/lib'),
          PosixPath('/nix/store/kxw6q8v6isaqjm702d71n2421cxamq68-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/bkxq1nfi6grmww5756ynr1aph7w04lkk-strip.sh/lib'),
          PosixPath('/nix/store/bnj8d7mvbkg3vdb07yz74yhl3g107qq5-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/8zxndz5ag0p6s526c2xyllhk1nrn4c3i-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/c8n9kcdddp9np665xz6ri61b383nxvz8-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/1i5y55x4b4m9qkx5dqbmr1r6bvrqbanw-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/wlwcf1nw2b21m4gghj70hbg1v7x53ld8-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/xiq6j4jsyj351p8q3yw9cg1hdqp9m685-gcc-wrapper-10.3.0/lib'),
          PosixPath('/nix/store/v7w0pspwq8r2b7k2sndxq3db843z7xm5-binutils-wrapper-2.35.2/lib')],
 'paths': [PosixPath('/nix/store/fm04jy2csjav9wvwzcfr53s6wfbdp5kq-1password-1.12.2')],
 'recursive': True,
 'runtime_dependencies': []}
searching for dependencies of /nix/store/fm04jy2csjav9wvwzcfr53s6wfbdp5kq-1password-1.12.2/bin/op
setting interpreter of /nix/store/fm04jy2csjav9wvwzcfr53s6wfbdp5kq-1password-1.12.2/bin/op
Traceback (most recent call last):
  File "/nix/store/lycra8danr1rkw20xp2igfj51bggj9a1-auto-patchelf.py", line 319, in <module>
    main()
  File "/nix/store/lycra8danr1rkw20xp2igfj51bggj9a1-auto-patchelf.py", line 296, in main
    autoPatchelf(
  File "/nix/store/lycra8danr1rkw20xp2igfj51bggj9a1-auto-patchelf.py", line 250, in autoPatchelf
    autoPatchelfFile(path, runtime_deps)
  File "/nix/store/lycra8danr1rkw20xp2igfj51bggj9a1-auto-patchelf.py", line 202, in autoPatchelfFile
    for dep in dependencies:
  File "/nix/store/lycra8danr1rkw20xp2igfj51bggj9a1-auto-patchelf.py", line 43, in get_dependencies
    for section in elf.iter_sections():
  File "/nix/store/mg6w3fh347i2axcc56kv7aswfqfphqyd-python3-3.9.6-env/lib/python3.9/site-packages/elftools/elf/elffile.py", line 133, in iter_sections
    yield self.get_section(i)
  File "/nix/store/mg6w3fh347i2axcc56kv7aswfqfphqyd-python3-3.9.6-env/lib/python3.9/site-packages/elftools/elf/elffile.py", line 112, in get_section
    section_header = self._get_section_header(n)
  File "/nix/store/mg6w3fh347i2axcc56kv7aswfqfphqyd-python3-3.9.6-env/lib/python3.9/site-packages/elftools/elf/elffile.py", line 526, in _get_section_header
    return struct_parse(
  File "/nix/store/mg6w3fh347i2axcc56kv7aswfqfphqyd-python3-3.9.6-env/lib/python3.9/site-packages/elftools/common/utils.py", line 39, in struct_parse
    stream.seek(stream_pos)
ValueError: seek of closed file
```
Report
https://termbin.com/1gr5
