From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tracee: init at 0.7.0
Date: Wed, 09 Mar 2022 17:18:22 +0000
Message-ID: <163477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163477
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Package tracee at ~`0.6.5`~ `0.7.0` for nixpkgs

~I tried building from source but had some issues :upside_down_face:~
~I got it to play ball by using `clang` wrapped until I can't, then using `clang-unwrapped`, then back to `clang` wrapped~
I use use normal wrapped clang, then a slightly modified wrapped clang called clang-bpf, then normal wrapped clang

to test `tracee-ebpf`:
```
$ sudo ./result/bin/tracee-ebpf \
	-o option:parse-arguments \
	--trace comm=bash \
	--trace follow \
	--trace event!='sched*'
```
to test that + `tracee-rules`:
```
$ sudo ./result/bin/tracee-ebpf \
	-o format:json \
	-o option:parse-arguments \
	--trace comm=bash \
	--trace follow \
	--trace event!='sched*' | \
	./result/bin/tracee-rules \
	--input-tracee file:stdin \
	--input-tracee format:json \
	--rules-dir ./result/share/tracee/rules

# you should expect

Loaded 14 signature(s): [TRC-1 TRC-13 TRC-2 TRC-14 TRC-3 TRC-11 TRC-9 TRC-4 TRC-5 TRC-12 TRC-8 TRC-6 TRC-10 TRC-7]

# then run within a bash shell: sudo strace ls
# you should expect

*** Detection ***
Time: 2022-03-29T20:57:42Z
Signature ID: TRC-2
Signature: Anti-Debugging
Data: map[]
Command: strace
Hostname: YOURHOSTNAME
```
You should also have `/sys/kernel/btf/vmlinux` (`ls /sys/kernel/btf/vmlinux` to check)

<https://aquasecurity.github.io/tracee/v0.7.0/install/prerequisites/>

**Note: I've put rules in `usr/share/tracee/rules` but tracee-rules can automatically use rules directly next to the binary. We could move them but I guess they're best opt in?**
```
result
├── bin
│   ├── tracee-ebpf
│   └── tracee-rules
└── share
    └── tracee
        ├── rules
        │   ├── anti_debugging_ptraceme.rego
        │   ├── builtin.so
        │   ├── cgroup_release_agent_modification.rego
        │   ├── code_injection.rego
        │   ├── disk_mount.rego
        │   ├── dropped_executable.rego
        │   ├── dynamic_code_loading.rego
        │   ├── fileless_execution.rego
        │   ├── helpers.rego
        │   ├── illegitimate_shell.rego
        │   ├── k8s_service_account_token.rego
        │   ├── kernel_module_loading.rego
        │   ├── kubernetes_certificate_theft_attempt.rego
        │   └── ld_preload.rego
        └── templates
            ├── csv.tmpl
            ├── falcosidekick.tmpl
            ├── rawjson.tmpl
            ├── simple.tmpl
            ├── sprig.tmpl
            └── xml.tmpl

```
###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [X] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [X] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/163477
base-commit: dfd01d846502dd5f33b6fa5aab44429e445f4866
