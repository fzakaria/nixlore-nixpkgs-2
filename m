From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: go_1_17 cannot build with -race
Date: Sun, 26 Sep 2021 02:44:18 +0000
Message-ID: <139496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139496
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The Go 1.17 derivation in unstable cannot build binaries with the race detector enabled. Invocations of `go test -race <anything>` fail with linker errors.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `git clone https://github.com/danderson/go-kdl` (any Go code will do, this is just a trivial project with some tests)
2. `nix-shell -p go_1_16`
3. `go test -race .` (note, this works)
4. `nix-shell -p go_1_17`
5. `go test -race .`

The build w/ race detector in 1.17 fails with:
```
# github.com/danderson/go-kdl.test
runtime/race(.text): relocation target getuid not defined
runtime/race(.text): relocation target pthread_self not defined
runtime/race(.text): relocation target sleep not defined
runtime/race(.text): relocation target usleep not defined
runtime/race(.text): relocation target abort not defined
runtime/race(.text): relocation target isatty not defined
runtime/race(.text): relocation target pthread_attr_getstack not defined
runtime/race(.text): relocation target sigaction not defined
runtime/race(.text): relocation target getrusage not defined
runtime/race(.text): relocation target syslog not defined
runtime/race(.text): relocation target confstr not defined
runtime/race(.text): relocation target getrlimit not defined
runtime/race(.text): relocation target pipe not defined
runtime/race(.text): relocation target sched_getaffinity not defined
runtime/race(.text): relocation target __sched_cpucount not defined
runtime/race(.text): relocation target pthread_attr_init not defined
runtime/race(.text): relocation target pthread_getattr_np not defined
runtime/race(.text): relocation target pthread_attr_destroy not defined
runtime/race(.text): relocation target exit not defined
runtime/race(.text): relocation target sysconf not defined
runtime/race(.text): relocation target setrlimit not defined
/nix/store/rcqw01kb9cm03bflmh4wacdq34vz8pbv-go-1.17.1/share/go/pkg/tool/linux_amd64/link: too many errors
unexpected fault address 0x7fd8044b8000
fatal error: fault
FAIL	github.com/danderson/go-kdl [build failed]
FAIL
```
This failure is the same regardless of the Go code being built. AFAICT, go_1_17 always fails to link runtime/race, which is included whenever `-race` is passed in.

### Expected behavior

`go test -race` should work.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.16, NixOS, 21.05.20210923.056a3c1 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210908_3c56f62`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/139496
