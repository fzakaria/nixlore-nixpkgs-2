From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] readline: default to readline81 instead of readline6
Date: Fri, 17 Dec 2021 12:59:37 +0000
Message-ID: <151090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151090
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I see a tig crash aarch64-darwin when attempting to search by pressing `/`, and `rl_initialize` is in the backtrace. The crash doesn't occur with the current version of readline (8.1). There's a ticket for keeping default versions current (#40015), but I couldn't find much discussion of updating readline in particular outside of a [comment](https://github.com/NixOS/nixpkgs/issues/40015#issuecomment-661458522) on that thread.

So I'm being bold and proposing to update readline to its latest version.

backtrace of tig crash
```
* thread #1, queue = 'com.apple.main-thread', stop reason = EXC_BAD_ACCESS (code=1, address=0x9f4)
    frame #0: 0x00000001002ccc6c libreadline.6.3.dylib`_rl_init_terminal_io + 272
libreadline.6.3.dylib`_rl_init_terminal_io:
->  0x1002ccc6c <+272>: ldr    w8, [x22, #0x9f4]
    0x1002ccc70 <+276>: cmp    w8, #0x0                  ; =0x0
    0x1002ccc74 <+280>: b.gt   0x1002ccc88               ; <+300>
    0x1002ccc78 <+284>: mov    w8, #0x4f
Target 0: (.tig-wrapped) stopped.
(lldb) bt
* thread #1, queue = 'com.apple.main-thread', stop reason = EXC_BAD_ACCESS (code=1, address=0x9f4)
  * frame #0: 0x00000001002ccc6c libreadline.6.3.dylib`_rl_init_terminal_io + 272
    frame #1: 0x00000001002b7c2c libreadline.6.3.dylib`readline_initialize_everything + 164
    frame #2: 0x00000001002b6dd0 libreadline.6.3.dylib`rl_initialize + 44
    frame #3: 0x00000001002b6d48 libreadline.6.3.dylib`readline + 36
    frame #4: 0x0000000100017f58 .tig-wrapped`read_prompt + 80
    frame #5: 0x0000000100020c20 .tig-wrapped`search_view + 56
    frame #6: 0x00000001000077f8 .tig-wrapped`main + 2608
    frame #7: 0x00000001000bd0f4 dyld`start + 520
```
###### Things done

- Built on platform(s) (Tested `bashInteractive`, `postgresql_13`, `tig`)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/151090
base-commit: 4c9568e20e292b93911fd91b4badcbb29833f624
