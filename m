From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Only first Python subtest failure is reported by nix-build
Date: Sat, 27 Nov 2021 02:22:02 +0000
Message-ID: <147558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147558
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When more than one subtest fails only the result of the first one is printed.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Check out nixpkgs master
1. Create `nixos/tests/example/default.nix`:
   ```
   let
     name = "example";
   in
   import ../make-test-python.nix ({ ... }: {
     testScript = builtins.readFile ./test.py;
   })
   ```
2. Create `nixos/tests/example/test.py`:
   ```
   with subtest("First"):
       assert False
   
   with subtest("Second"):
       assert False
   ```
3. `nix-build nixos/tests/example/default.nix` 

The resulting output:

```
$ nix-build nixos/tests/example/default.nix
these derivations will be built:
  /nix/store/3qz2c6fqyljxlm6ykskiq6q62k303sya-vm-test-run-unnamed.drv
building '/nix/store/3qz2c6fqyljxlm6ykskiq6q62k303sya-vm-test-run-unnamed.drv'...
Machine state will be reset. To keep it, pass --keep-vm-state
start all VLans
(0.00 seconds)
run the VM test script
additionally exposed symbols:
    ,
    ,
    start_all, test_script, machines, vlans, driver, log, os, create_machine, subtest, run_tests, join_all, retry, serial_stdout_off, serial_stdout_on, Machine
First
Test "First" failed with error: ""
cleanup
(0.00 seconds)
builder for '/nix/store/3qz2c6fqyljxlm6ykskiq6q62k303sya-vm-test-run-unnamed.drv' failed with exit code 1
error: build of '/nix/store/3qz2c6fqyljxlm6ykskiq6q62k303sya-vm-test-run-unnamed.drv' failed
```

### Expected behavior

Both "First" and "Second" should be reported as failures.

### Notify maintainers

@FRidh @tfc @Synthetica9 @roberth @talyz @blaggacao @dasJ 

### Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.80, NixOS, 21.05.4371.91e6a9a6568 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.05.4371.91e6a9a6568, home-manager-21.05"`
 - channels(victor): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147558
