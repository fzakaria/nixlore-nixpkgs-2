From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildFHSEnv: use bubblewrap by default
Date: Thu, 11 May 2023 20:05:36 +0000
Message-ID: <225748.c1544604951@nixpkgs.nixlore.dev>
In-Reply-To: <225748@nixpkgs.nixlore.dev>
References: <225748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225748#issuecomment-1544604951
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just bisected a problem with `gdb` to here:
```
$ $(nix-build --no-out-link --expr 'with import <nixpkgs> {}; buildFHSUserEnv { name = "fhs"; runScript = writeScript "test" "exec ${gdb}/bin/gdb ${hello}/bin/hello -ex r"; }')/bin/fhs
GNU gdb (GDB) 13.1
Copyright (C) 2023 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
Type "show copying" and "show warranty" for details.
This GDB was configured as "x86_64-unknown-linux-gnu".
Type "show configuration" for configuration details.
For bug reporting instructions, please see:
<https://www.gnu.org/software/gdb/bugs/>.
Find the GDB manual and other documentation resources online at:
    <http://www.gnu.org/software/gdb/documentation/>.

For help, type "help".
Type "apropos word" to search for commands related to "word"...
Reading symbols from /nix/store/vd7m25a2r2v96ir53nrk8yxv73lnzc9s-hello-2.12.1/bin/hello...
(No debugging symbols found in /nix/store/vd7m25a2r2v96ir53nrk8yxv73lnzc9s-hello-2.12.1/bin/hello)
Starting program: /nix/store/vd7m25a2r2v96ir53nrk8yxv73lnzc9s-hello-2.12.1/bin/hello
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/usr/lib/libthread_db.so.1".
Hello, world!
[Inferior 1 (process 30) exited normally]
[1]  + 1990217 suspended (tty output)
$
```
It seems that signals  from the child process are causing bwrap to suspend.  I haven't dug into it much yet.
