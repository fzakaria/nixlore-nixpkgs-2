From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nats-server: 2.7.2 -> 2.7.4
Date: Sat, 12 Mar 2022 18:45:21 +0000
Message-ID: <163887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163887
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
Fixes: CVE-2022-26652

https://www.openwall.com/lists/oss-security/2022/03/10/1

Still working on the nats-streaming-server update.
```
=== RUN   TestSignalTrapsSIGTERM
    server_test.go:191: process not started yet, make sure you `go install` first!
        1 - github.com/nats-io/nats-streaming-server/server/server_test.go:190
        2 - github.com/nats-io/nats-streaming-server/server/server_test.go:304
        3 - github.com/nats-io/nats-streaming-server/server/signal_test.go:141
        4 - testing/testing.go:1259
        5 - runtime/asm_amd64.s:1581
--- FAIL: TestSignalTrapsSIGTERM (2.01s)
=== RUN   TestSignalReload
    server_test.go:191: process not started yet, make sure you `go install` first!
        1 - github.com/nats-io/nats-streaming-server/server/server_test.go:190
        2 - github.com/nats-io/nats-streaming-server/server/server_test.go:304
        3 - github.com/nats-io/nats-streaming-server/server/signal_test.go:169
        4 - testing/testing.go:1259
        5 - runtime/asm_amd64.s:1581
--- FAIL: TestSignalReload (2.01s)
=== RUN   TestNATSServerConfigReloadFollowedByReopen
    server_test.go:191: open nss.log: no such file or directory
        1 - github.com/nats-io/nats-streaming-server/server/server_test.go:190
        2 - github.com/nats-io/nats-streaming-server/server/server_test.go:304
        3 - github.com/nats-io/nats-streaming-server/server/signal_test.go:210
        4 - testing/testing.go:1259
        5 - runtime/asm_amd64.s:1581
--- FAIL: TestNATSServerConfigReloadFollowedByReopen (2.02s)
FAIL
FAIL    github.com/nats-io/nats-streaming-server/server 203.149s
FAIL
```
###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/163887
base-commit: 3222d8665d246414f5a1588412db7a1f46cc35e8
