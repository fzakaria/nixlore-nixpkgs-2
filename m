From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rover: supergraph: unwrapped binary ~/.rover/bin/supergraph-* is used
Date: Fri, 09 Jun 2023 17:02:53 +0000
Message-ID: <236886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236886
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When I run `rover supergraph compose --config`, rover downloads an unwrapped binary in ~/.rover/bin and try to run it.

### Steps To Reproduce
Steps to reproduce the behavior:
```sh
cat >test.graphql <<EOF
type Query {
  hello: String!
}
EOF

cat >test.yaml <<EOF
federation_version: 2
subgraphs:
  test:
    routing_url: http://127.0.0.1:8000
    schema:
      file: ./test.graphql
EOF

rover supergraph compose --config test.yaml
# or nix run nixpkgs#rover -- supergraph compose --config test.yaml
```
```
⌛ resolving SDL for subgraphs defined in test.yaml
WARN: An exact federation_version was not specified in 'test.yaml'. Future versions of `rover supergraph compose` will fail without specifying an exact federation version. See https://www.apollographql.com/docs/rover/commands/supergraphs#setting-a-composition-version for more information.
🎶 composing supergraph with Federation v2.4.7
error: Failed to execute command

Caused by:
    No such file or directory (os error 2)
```
### Expected behavior

### Screenshots

### Additional context
```sh
strace -f -e trace=file rover supergraph compose --config test.yaml 2>&1 | rg -C 10 ENOENT

# [...]
[pid 1081709] mkdir("/tmp/supergraph.QRGTUgqccbvj", 0777) = 0
[pid 1081709] openat(AT_FDCWD, "/tmp/supergraph.QRGTUgqccbvj/config.yml", O_WRONLY|O_CREAT|O_TRUNC|O_CLOEXEC, 0666) = 7
🎶 composing supergraph with Federation v2.4.7
[pid 1081709] openat(AT_FDCWD, "/dev/null", O_RDONLY|O_CLOEXEC) = 8
strace: Process 1081722 attached
[pid 1081722] execve("/home/bbigras/.rover/bin/supergraph-v2.4.7", ["/home/bbigras/.rover/bin/supergr"..., "compose", "/tmp/supergraph.QRGTUgqccbvj/con"...], 0x7fd914007080 /* 135 vars */) = -1 ENOENT (No such file or directory)
[pid 1081722] +++ exited with 127 +++
[pid 1081711] --- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=1081722, si_uid=1000, si_status=127, si_utime=0, si_stime=0} ---
[pid 1081709] statx(AT_FDCWD, "/tmp/supergraph.QRGTUgqccbvj", AT_STATX_SYNC_AS_STAT|AT_SYMLINK_NOFOLLOW, STATX_ALL, {stx_mask=STATX_ALL|STATX_MNT_ID, stx_attributes=0, stx_mode=S_IFDIR|0755, stx_size=20, ...}) = 0
[pid 1081709] openat(AT_FDCWD, "/tmp/supergraph.QRGTUgqccbvj", O_RDONLY|O_NOFOLLOW|O_CLOEXEC|O_DIRECTORY) = 7
[pid 1081709] newfstatat(7, "", {st_mode=S_IFDIR|0755, st_size=20, ...}, AT_EMPTY_PATH) = 0
[pid 1081709] unlinkat(7, "config.yml", 0) = 0
[pid 1081709] unlinkat(AT_FDCWD, "/tmp/supergraph.QRGTUgqccbvj", AT_REMOVEDIR) = 0
```
### Notify maintainers

@ivanbrennan @aaronarinder

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.4-zen1, NixOS, 23.11 (Tapir), 23.11.20230605.7409480`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/run/current-system/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/236886
