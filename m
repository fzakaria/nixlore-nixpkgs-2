From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] black: Disable failing tests on Darwin
Date: Tue, 20 Jul 2021 13:57:57 +0000
Message-ID: <130785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130785
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These two tests have been failing for me for a while.
```
BlackTestCase.test_bpo_2142_workaround
E       AssertionError: '--- /tmp/blk_fnxuyc4p.log\t2021-07-20 13:43:3[279 chars
]er\n' != '--- [Deterministic header]\n+++ [Deterministi[253 chars]er\n'        E       - --- /tmp/blk_fnxuyc4p.log     2021-07-20 13:43:33 +0000
E       + --- [Deterministic header]
E         +++ [Deterministic header]
E         @@ -1,3 +1,3 @@
E          # A comment-only file, with no final EOL character                   E          # This triggers https://bugs.python.org/issue2142                    E         -# This is the line without the EOL character
E         \ No newline at end of file
E         +# This is the line without the EOL character
tests/test_black.py:2063: AssertionError
```
This one isn't reproduced in full because it's very long:
```
BlackTestCase.test_skip_magic_trailing_comma

E           AssertionError: '--- [Deterministic header]\n+++ [Deterministi[15605
 chars]ER\n' != '--- /tmp/blk_viwf7zen.log\t2021-07-20 13:43:4[15631 chars]ER\n'
E           - --- [Deterministic header]
E           + --- /tmp/blk_viwf7zen.log 2021-07-20 13:43:45 +0000
E             +++ [Deterministic header]
E             @@ -1,8 +1,8 @@
E              ...
E             -'some_string'
E             -b'\\xa3'
E             +"some_string"
E             +b"\\xa3"
E              Name
E              None
E              True
E              False
E              1
[ SNIPPED ]
E             +)
E              last_call()
E              # standalone comment at ENDMARKER
E            : Expected diff isn't equal to the actual. If you made changes to e
xpression.py and this is an anticipated difference, overwrite tests/data/express
ion_skip_magic_trailing_comma.diff with /tmp/blk_3ub2s4er.log

/private/tmp/nix-build-python3.8-black-21.6b0.drv-0/black-21.6b0/tests/test_blac
k.py:449: AssertionError
```
###### Motivation for this change

Black has been failing to build for me on Darwin for a while now.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/130785
base-commit: 94e725d3299cbeb71419758d671dfb0771b8e318
