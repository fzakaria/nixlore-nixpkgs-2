From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pwntools: Allow to use any debugger
Date: Thu, 20 Aug 2020 18:40:19 +0000
Message-ID: <95870.c677832482@nixpkgs.nixlore.dev>
In-Reply-To: <95870@nixpkgs.nixlore.dev>
References: <95870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95870#issuecomment-677832482
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a mean to test the PR quickly in a shell (note that `pwntools` expects you to run inside a `tmux` shell to start the debugger in another window):
```shell
cat <<__EOF__ > script.py
import sys
from pwn import *

binary = sys.argv[1]
io = gdb.debug([binary])

io.interactive()
__EOF__
python script.py $(which cat)
```
A different debugger is used whether you started your shell with:
  * `nix-shell -p "with import <nixpkgs> {}; pkgs.python3Packages.pwntools"` - `gdb`;
  * or `nix-shell -p "with import <nixpkgs> {}; pkgs.python3Packages.pwntools.override{ debugger = pkgs.pwndbg; }"` - `pwndbg`.
