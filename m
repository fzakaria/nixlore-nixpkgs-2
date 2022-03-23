From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kitty0.24.4 : "ld: -stack_size option can only be used when linking a main executable" in aarch64-darwin
Date: Wed, 23 Mar 2022 06:24:59 +0000
Message-ID: <165387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165387
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Can't build kitty 0.24.4 in aarch64-darwin.
### Steps To Reproduce
```console
nix build ./nixpkgs#kitty
```
### Expected behavior
```console
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/181f5jiqivbw5lz3ng9qz47fb2612kwm-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/update-on-ubuntu
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/crkc2hadcrrkk68h8w3bhcbp46w1n76b-fix-zsh-completion-test-1.patch
patching file kitty_tests/shell_integration.py
applying patch /nix/store/9kirvfylq19rphrja772l59vzq992vj9-fix-zsh-completion-test-2.patch
patching file kitty_tests/shell_integration.py
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
building
CC: ['clang'] (11, 1)
[65/65] Compiling kitty/gl-wrapper.c ... done
[6/6] Linking kittens/choose/subseq_matcher ... done
Linking kittens/unicode_input/unicode_names ...
clang -Wextra -Wfloat-conversion -Wno-missing-field-initializers -Wall -Wstrict-prototypes -std=c11 -O3 -fwrapv -fstack-protector-strong -pipe -fvisibility=hidden -D_FORTIFY_SOURCE=2 -DKITTY_HAS_RS_SIG_ARGS -Ikitty -I/nix/store/mqdppmn4n37dkqwx71g88a8pa5h676gj-python3-3.9.10/include/python3.9 -Wall -O3 -shared build/unicode_names-unicode_names.c.o -ldl -lncurses -framework CoreFoundation -L/nix/store/mqdppmn4n37dkqwx71g88a8pa5h676gj-python3-3.9.10/lib -lpython3.9 -Wl,-stack_size,1000000 -framework CoreFoundation -o build/kittens/unicode_input/unicode_names.so
ld: -stack_size option can only be used when linking a main executable
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
```
### Notify maintainers

@tex @rvolosatovs @Luflosi
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.4.0, macOS 12.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/165387
