From: "rajivr" <rajivr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `gtk-doc` fails to cross-compile for aarch64 on `nixos-unstable`
Date: Mon, 22 Mar 2021 08:14:28 +0000
Message-ID: <117181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117181
X-GitHub-Login: rajivr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`glib` fails to cross-compile for commit  `f5e8bdd07d1a`. (I am trying to use `mobile-nixos` cache for the toolchain).

**To Reproduce**

This [gist](https://gist.github.com/rajivr/36901798d440fd372db06014f9c322db) has `flake.nix`, `flake.lock` and `cross-hacks.nix` needed to reproduce the issue.

Running `nix build` with the above files in a directory, will reproduce the build failure, with the following error.

```
error: --- Error --- nix-daemon
builder for '/nix/store/1fhg4sfqix16p9w16b4gsf93mh0wg0nz-gtk-doc-1.33.2-aarch64-unknown-linux-gnu.drv' failed with exit code 2; last 10 log lines:                                                                             
      p, stdout, stderr = mesonlib.Popen_safe(cmd)
    File "/nix/store/3hmi5hcpvnanxxkwqbi1vxiil2b4ba0p-meson-0.57.1/lib/python3.8/site-packages/mesonbuild/mesonlib/universal.py", line 1320, in Popen_safe
      p = subprocess.Popen(args, universal_newlines=True, close_fds=False,
    File "/nix/store/v3bj7jrns4sk6yj2rp30p6v2l7p707az-python3-3.8.8/lib/python3.8/subprocess.py", line 858, in __init__
      self._execute_child(args, executable, preexec_fn, close_fds,
    File "/nix/store/v3bj7jrns4sk6yj2rp30p6v2l7p707az-python3-3.8.8/lib/python3.8/subprocess.py", line 1596, in _execute_child
      self._posix_spawn(args, executable, env, restore_signals,
    File "/nix/store/v3bj7jrns4sk6yj2rp30p6v2l7p707az-python3-3.8.8/lib/python3.8/subprocess.py", line 1547, in _posix_spawn
      self.pid = os.posix_spawn(executable, args, env, **kwargs)
  OSError: [Errno 8] Exec format error: '/nix/store/l2chfxk5ci12hg171fxk11y55kj4znfg-python3-3.8.8-aarch64-unknown-linux-gnu/bin/python3'
error: --- Error --- nix-daemon
1 dependencies of derivation '/nix/store/8dwpqd7i970liw23hm41gyrf3pjf0bzv-glib-2.66.4-aarch64-unknown-linux-gnu.drv' failed to build                                                                                                         
```

**Notify maintainers**

@lovek323 @worldofpeace @Mic92 @samueldr

---
GitHub: https://github.com/NixOS/nixpkgs/issues/117181
