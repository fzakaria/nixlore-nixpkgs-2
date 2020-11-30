From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.mypy: compile with mypyc
Date: Mon, 30 Nov 2020 16:20:45 +0000
Message-ID: <105462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105462
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Mypy includes `mypyc`, a compiler that translates annotated Python to C, which can be compiled into a Python module. When `mypy` itself is compiled with `mypyc`, it is about 4 times faster than the interpreted `mypy`, so using the compiled version is especially useful on large codebases where typechecking can take a long time.

[The wheels distributed on Pypi have included a mypyc-compiled mypy by default since version 0.700](http://mypy-lang.blogspot.com/2019/04/mypy-0700-released-up-to-4x-faster.html), but because those wheels are platform-specific, we can't take advantage of them. With this change, we build `mypy` with `mypyc` from source, so it should work across all supported platforms.

Ideally taking advantage of `mypyc` would be as simple as setting [`MYPY_USE_MYPYC=1`](https://github.com/python/mypy/blob/88f76ee0e95674cc1ff4c723a86156823fb06291/setup.py#L84), but due to a few issues that have since been fixed upstream, this is not possible for v0.790. I expect that in a future version that will work, but for now, take the source from GitHub (because the package on Pypi is missing some files), and apply a few patches.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Running the bare `mypyc` binary fails with this message:
```
Traceback (most recent call last):
  File "build/setup.py", line 2, in <module>
    from mypyc.build import mypycify
ModuleNotFoundError: No module named 'mypyc'
```
But it also does that on master, so that is not a change introduced by this PR.

You can tell that `mypyc` did its work because `lib/python3.8/site-packages/mypy` is now full of `.cpython-38-x86_64-linux-gnu.so`-files for every module. These are the compiled modules.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/105462
base-commit: ee1a1f8c89cbbf514b4ddd441bf8557f63ab6e3b
