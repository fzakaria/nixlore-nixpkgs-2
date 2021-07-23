From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darwin bootstrap tools compilation issue with custom prefix
Date: Fri, 23 Jul 2021 16:15:04 +0000
Message-ID: <131254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131254
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

First of all: sorry for the somewhat incomplete bug report, I'm currently in between meetings but wanted to file this before I forget. I'll try to backfill some of the details. I couldn't find anything super related for 'install_name_tool: changing install names or rpaths can't be redone'

When trying to compile from source with a custom store prefix, on my macOS Big Sur machine I run into an issue on unstable (not on 21.05):

```
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/id
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/install
error: install_name_tool: changing install names or rpaths can't be redone for: /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/install (for architecture x86_64) because larger updated load commands do not fit (the program must be relinked, and you may need to use -headerpad or -headerpad_max_install_names)
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/install_name_tool
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/join
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/kill
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/ld
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/link
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/lipo
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/ln
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/logname
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/ls
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/make
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/md5sum
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/mkdir
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/mkfifo
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/mknod
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/mktemp
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/mv
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/nice
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/nl
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/nm
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/nohup
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/nproc
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/numfmt
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/od
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/otool
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/paste
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/patch
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/pr
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/printenv
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/printf
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/ptx
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/pwd
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/ranlib
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/readlink
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/realpath
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/rm
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/rmdir
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/sdiff
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/sed
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/seq
error: install_name_tool: changing install names or rpaths can't be redone for: /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/seq (for architecture x86_64) because larger updated load commands do not fit (the program must be relinked, and you may need to use -headerpad or -headerpad_max_install_names)
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/sleep
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/sort
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/split
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/stat
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/stdbuf
error: install_name_tool: changing install names or rpaths can't be redone for: /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/stdbuf (for architecture x86_64) because larger updated load commands do not fit (the program must be relinked, and you may need to use -headerpad or -headerpad_max_install_names)
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/strip
patching /opt/facebook/nix/store/z7xkffxky9q39bhg1shays5dk6f16ysn-bootstrap-tools/bin/stty
```


### Notify maintainers

@copumpkin and @toonn (because a lot of the recent commits were yours and you might have some context)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/131254
