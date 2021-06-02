From: "12Boti" <12Boti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot `import lldb` in lldb anymore
Date: Wed, 02 Jun 2021 17:44:09 +0000
Message-ID: <125183.c853252872@nixpkgs.nixlore.dev>
In-Reply-To: <125183@nixpkgs.nixlore.dev>
References: <125183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125183#issuecomment-853252872
X-GitHub-Login: 12Boti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've found the cause of the problem:
```sh
❯ ls -l /nix/store/rc1fg987w2ykxqi342hz9hxvanj484d1-lldb-11.1.0/lib/python3.8/site-packages/lldb/
total 179
-r--r--r-- 2 root root   4415 Jan  1  1970 embedded_interpreter.py
dr-xr-xr-x 3 root root      9 Jan  1  1970 formatters
-r--r--r-- 3 root root 619556 Jan  1  1970 __init__.py
lrwxrwxrwx 4 root root     30 Jan  1  1970 lldb-argdumper -> ../../../../bin/lldb-argdumper
lrwxrwxrwx 3 root root     19 Jan  1  1970 _lldb.so -> ../../../liblldb.so
dr-xr-xr-x 2 root root      5 Jan  1  1970 utils
```
`_lldb.so` is a broken symlink, because `liblldb.so` is now in a different output, in `lldb.lib` (instead of `lldb.out`). A solution might be to move the python library to `lldb.lib` too.
