From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cross-compilation support for systemd broken
Date: Sun, 28 Feb 2021 18:41:39 +0000
Message-ID: <114687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114687
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Somehow cross-compilation support for systemd is broken by this change: https://github.com/NixOS/nixpkgs/pull/112276 (specifically the top-level change: e89933197249). When I revert that change, systemd cross-compiles successfully again. However, I assume that just reverting it is not really the correct solution.

Any idea how this can be fixed?

E.g. this fails: `nix build https://github.com/NixOS/nixpkgs/archive/ddf21160e30fbd75c344a8939cc6d518f88409a1.tar.gz#pkgsCross.aarch64-multiplatform.systemdMinimal` (current latest commit on master)

**To Reproduce**
Steps to reproduce the behavior:
1. `nix build https://github.com/NixOS/nixpkgs/archive/ddf21160e30fbd75c344a8939cc6d518f88409a1.tar.gz#pkgsCross.aarch64-multiplatform.systemdMinimal`

**Expected behavior**

Cross-compiling systemd works, as it seems to do with that change reverted.

**Additional context**

Build error log
```
rick@nixos-asus:~/hobby/mobile-nixos$ nix build https://github.com/NixOS/nixpkgs/archive/master.tar.gz#pkgsCross.aarch64-multiplatform.systemdMinimal
error: --- Error ----------------------------------------------------------------------------------------------- nix
builder for '/nix/store/971im6rrzr40h9z0zk2wp6cfaw4lbgrv-systemd-minimal-247.3-aarch64-unknown-linux-gnu.drv' failed with exit code 2; last 10 log lines:
      pc, self.stdout, self.stderr = self.run_command(cmd, args, env, source_dir, build_dir, subdir, mesonintrospect, in_builddir, check)
    File "/nix/store/0wjnbyh3dpgx43kzvh6wcsdx9fg92rwd-meson-0.56.0/lib/python3.8/site-packages/mesonbuild/interpreter.py", line 200, in run_command
      p, o, e = Popen_safe(command_array, stdout=stdout, env=child_env, cwd=cwd)
    File "/nix/store/0wjnbyh3dpgx43kzvh6wcsdx9fg92rwd-meson-0.56.0/lib/python3.8/site-packages/mesonbuild/mesonlib.py", line 1217, in Popen_safe
      p = subprocess.Popen(args, universal_newlines=True, close_fds=False,
    File "/nix/store/yl69v76azrz4daiqksrhb8nnmdiqdjg9-python3-3.8.8/lib/python3.8/subprocess.py", line 858, in __init__
      self._execute_child(args, executable, preexec_fn, close_fds,
    File "/nix/store/yl69v76azrz4daiqksrhb8nnmdiqdjg9-python3-3.8.8/lib/python3.8/subprocess.py", line 1706, in _execute_child
      raise child_exception_type(errno_num, err_msg, err_filename)
  OSError: [Errno 8] Exec format error: '/build/source/tools/xml_helper.py'
rick@nixos-asus:~/hobby/mobile-nixos$ nix build https://github.com/NixOS/nixpkgs/archive/master.tar.gz#pkgsCross.aarch64-multiplatform.systemdMinimal
error: --- Error ----------------------------------------------------------------------------------------------- nix
builder for '/nix/store/971im6rrzr40h9z0zk2wp6cfaw4lbgrv-systemd-minimal-247.3-aarch64-unknown-linux-gnu.drv' failed with exit code 2; last 10 log lines:
      pc, self.stdout, self.stderr = self.run_command(cmd, args, env, source_dir, build_dir, subdir, mesonintrospect, in_builddir, check)
    File "/nix/store/0wjnbyh3dpgx43kzvh6wcsdx9fg92rwd-meson-0.56.0/lib/python3.8/site-packages/mesonbuild/interpreter.py", line 200, in run_command
      p, o, e = Popen_safe(command_array, stdout=stdout, env=child_env, cwd=cwd)
    File "/nix/store/0wjnbyh3dpgx43kzvh6wcsdx9fg92rwd-meson-0.56.0/lib/python3.8/site-packages/mesonbuild/mesonlib.py", line 1217, in Popen_safe
      p = subprocess.Popen(args, universal_newlines=True, close_fds=False,
    File "/nix/store/yl69v76azrz4daiqksrhb8nnmdiqdjg9-python3-3.8.8/lib/python3.8/subprocess.py", line 858, in __init__
      self._execute_child(args, executable, preexec_fn, close_fds,
    File "/nix/store/yl69v76azrz4daiqksrhb8nnmdiqdjg9-python3-3.8.8/lib/python3.8/subprocess.py", line 1706, in _execute_child
      raise child_exception_type(errno_num, err_msg, err_filename)
  OSError: [Errno 8] Exec format error: '/build/source/tools/xml_helper.py'
```
I've looked into what fails to execute -- it's trying to execute a cross-compiled python (build for aarch64). I find this weird, as it's only listed in the nativeBuildPackages. `patchShebangs` is called on the tools dir, but apparently that doesn't inject the wrapped python version properly.

I find it hard to figure out where it goes wrong, but I think this has something to do with patchShebangs and how it replaces the shebang. It should replace the python with the wrapped version, but I'm not sure how that would be done and if there's any script we normally use for that (other than substituteInPlace).

**Notify maintainers**

- systemd: @andir @flokli @Kloenk
- the top-level shell change: @siraben

**Metadata**

rick@nixos-asus:~$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.17-hardened1, NixOS, 21.05pre272380.f6b5bfdb470 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201205_a5d85d0`
 - channels(rick): `""`
 - channels(root): `"nixos-21.05pre272380.f6b5bfdb470, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: systemdMinimal
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114687
