From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tensorflow: inappropriate dependency on keras
Date: Sun, 17 Sep 2023 19:10:52 +0000
Message-ID: <255733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255733
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`tensorflow` currently depends on `keras`. However, the current `keras` codebase expects `tensorflow` to be installed in order to build the TF API (see https://github.com/keras-team/keras/blob/master/BUILD#L95 and https://github.com/keras-team/keras/blob/master/keras/api/generator_wrapper.py#L17). Therefore, attempts to build `keras` from source would lead to a circular dependency.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Setup a fresh `nix` system
2. Run `nix-build --dry-run -A python310Packages.tensorflow`
3. See `keras` among the dependencies

### Expected behavior
`keras` is not among the (direct or transitive) dependencies.

### Additional context
I'm not sure why there is the `keras` dependency at all. But `pkgs/development/python-modules/tensorflow/default.nix` currently implements a short test using `keras`. If this is the only reason, I would suggest to remove that test, and to re-add it in the `keras` package and/or to write another test that doesn't need `keras`.

### Notify maintainers

@abbradar 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-83-generic, Ubuntu, 22.04.3 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255733
