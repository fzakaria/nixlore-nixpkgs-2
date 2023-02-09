From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: legacyPackages.x86_64-linux.pkgsCross.aarch64-android.linuxHeaders
Date: Thu, 09 Feb 2023 00:31:27 +0000
Message-ID: <215409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215409
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

On 1945d198852b59e5d0dc1576a3af930f80454e37:

```
nix-repl> :b legacyPackages.x86_64-linux.pkgsCross.aarch64-android.linuxHeaders
error: Package ‘python-2.7.18.6’ in /nix/store/gsbfsbpqh5j7lmall7fwi8pxs9h682a1-source/pkgs/development/interpreters/python/cpython/2.7/default.nix:330 is marked as insecure, refusing to evaluate.


       Known issues:
        - Python 2.7 has reached its end of life after 2020-01-01. See https://www.python.org/doc/sunset-python-2/.

       You can install it anyway by allowing this package, using the
       following methods:

       a) To temporarily allow all insecure packages, you can use an environment
          variable for a single invocation of the nix tools:

            $ export NIXPKGS_ALLOW_INSECURE=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) for `nixos-rebuild` you can add ‘python-2.7.18.6’ to
          `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
          like so:

            {
              nixpkgs.config.permittedInsecurePackages = [
                "python-2.7.18.6"
              ];
            }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
          ‘python-2.7.18.6’ to `permittedInsecurePackages` in
          ~/.config/nixpkgs/config.nix, like so:

            {
              permittedInsecurePackages = [
                "python-2.7.18.6"
              ];
            }
```

### Additional context

This has many knock-on consequences .. maybe like all of legacyPackages.x86_64-linux.pkgsCross.aarch64-android fails to build (at least a few packages I looked at depend on linuxHeaders through a pretty common-looking stdenv path).

### Notify maintainers

@s1341 @r-burns

---
GitHub: https://github.com/NixOS/nixpkgs/issues/215409
