From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orangefs: pull upstream fix for -fno-common toolchains
Date: Mon, 23 May 2022 20:39:14 +0000
Message-ID: <174030.c1135116824@nixpkgs.nixlore.dev>
In-Reply-To: <174030@nixpkgs.nixlore.dev>
References: <174030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174030#issuecomment-1135116824
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To trigger build failure one needs to remove a `nixpkgs`-specific `-fcommon` hack. One of the way to do it is to pass `-fno-common` flag:
```
$ nix build -L --impure --expr 'with import <nixpkgs> {}; orangefs.overrideAttrs (oa: {   NIX_CFLAGS_COMPILE = (["-fno-common"] ++ [oa.NIX_CFLAGS_COMPILE or ""]); })'
...
orangefs> /nix/store/3fqi6nigj8dkbvjnw8y4dy59gkq8vsj4-binutils-2.38/bin/ld: src/common/mgmt/pint-worker-external.po:(.bss+0x80): multiple definition of `PINT_worker_threaded_queues_impl'; src/common/mgmt/pint-mgmt.po:(.bss+0xe0): first defined here
orangefs> /nix/store/3fqi6nigj8dkbvjnw8y4dy59gkq8vsj4-binutils-2.38/bin/ld: src/common/mgmt/pint-worker-external.po:(.bss+0xc0): multiple definition of `PINT_worker_queues_impl'; src/common/mgmt/pint-mgmt.po:(.bss+0x120): first defined here
orangefs> /nix/store/3fqi6nigj8dkbvjnw8y4dy59gkq8vsj4-binutils-2.38/bin/ld: src/common/mgmt/pint-worker-external.po:(.data.rel.local+0x0): multiple definition of `PINT_worker_external_impl'; src/common/mgmt/pint-mgmt.po:(.bss+0x20): first defined here
orangefs> src/apps/kernel/linux/pvfs2-client-core.c: In function 'remove_op_from_ops_in_progress_table':
orangefs> src/apps/kernel/linux/pvfs2-client-core.c:556:20: warning: variable 'tmp_vfs_request' set but not used [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-but-set-variable-Wunused-but-set-variable8;;]
orangefs>   556 |     vfs_request_t *tmp_vfs_request = NULL;
orangefs>       |                    ^~~~~~~~~~~~~~~
orangefs> src/apps/kernel/linux/pvfs2-client-core.c: In function 'main':
orangefs> src/apps/kernel/linux/pvfs2-client-core.c:5053:16: warning: variable 'local_time' set but not used [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-but-set-variable-Wunused-but-set-variable8;;]
orangefs>  5053 |     struct tm *local_time = NULL;
orangefs>       |                ^~~~~~~~~~
orangefs> collect2: error: ld returned 1 exit status
orangefs> make: *** [Makefile:976: lib/libpvfs2.so] Error 1
orangefs> make: *** Waiting for unfinished jobs....
orangefs> collect2: error: ld returned 1 exit status
orangefs> make: *** [Makefile:929: src/server/pvfs2-server] Error 1
```
