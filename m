From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: allow environment variable for /etc/ files (i.e. /etc/protocols)
Date: Mon, 13 Sep 2021 03:19:30 +0000
Message-ID: <137601.c917805163@nixpkgs.nixlore.dev>
In-Reply-To: <137601@nixpkgs.nixlore.dev>
References: <137601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137601#issuecomment-917805163
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is my test:
```c
#include <netdb.h>
#include <stdio.h>

int main(int argc, char *argv[]) {
    struct protoent *proto = getprotobyname("tcp");
    if (proto == 0) {
        printf("FAILED\n");
        return 1;
    }
    printf("SUCCESS\n");
    return 0;
}
```
Build it against the new glibc
```bash
❯ nix-build -A glibc
..
/nix/store/837pi3x58gbf3dksy8bcj05frmgh8h22-glibc-2.33-47

❯ gcc -L "/nix/store/837pi3x58gbf3dksy8bcj05frmgh8h22-glibc-2.33-47/lib" \
       -I "/nix/store/837pi3x58gbf3dksy8bcj05frmgh8h22-glibc-2.33-47/include" \
       -Wl,--rpath="/nix/store/837pi3x58gbf3dksy8bcj05frmgh8h22-glibc-2.33-47/lib" \
       -Wl,--dynamic-linker="/nix/store/837pi3x58gbf3dksy8bcj05frmgh8h22-glibc-2.33-47/lib/ld-linux-x86-64.so.2" \
       -o test_netbase.out \
       test.c

❯ ldd test_netbase.out
	linux-vdso.so.1 (0x00007ffd34f71000)
	/lib/x86_64-linux-gnu/libnss_cache.so.2 (0x00007f8e44fbe000)
	libc.so.6 => /nix/store/837pi3x58gbf3dksy8bcj05frmgh8h22-glibc-2.33-47/lib/libc.so.6 (0x00007f8e44df9000)
	/nix/store/837pi3x58gbf3dksy8bcj05frmgh8h22-glibc-2.33-47/lib/ld-linux-x86-64.so.2 => /lib64/ld-linux-x86-64.so.2 (0x00007f8e44fcc000)
```
Get rid of `/etc/protocols` on my machine now
```bash
sudo mv /etc/protocols /etc/protocols.bak
```
Run the program
```bash
❯ ./test_netbase.out
FAILED
```
:(
```bash
strace ./test_netbase.out
...
openat(AT_FDCWD, "/var/db/protocols.db", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/etc/protocols", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(1, "", {st_mode=S_IFCHR|0620, st_rdev=makedev(0x88, 0x1), ...}, AT_EMPTY_PATH) = 0
write(1, "FAILED\n", 7FAILED
)                 = 7
exit_group(1)                           = ?
+++ exited with 1 +++
```
Ugh that define is not enough @SuperSandro2000  :(

The whole machinery in glibc to actually read the protocol files is crazy.
