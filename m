From: "ruby0b" <ruby0b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ruff-lsp: init at 0.0.18
Date: Fri, 17 Feb 2023 18:39:40 +0000
Message-ID: <216841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216841
X-GitHub-Login: ruby0b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
A Language Server Protocol implementation for Ruff: https://github.com/charliermarsh/ruff-lsp

I had to package the ruff python "library" (useless python package building the actual rust program using maturin) as well even though ruff itself is [already in nixpkgs](https://github.com/NixOS/nixpkgs/blob/2abea38e0824edd57a3dcfe02f84e09a3a3734c5/pkgs/development/tools/ruff/default.nix).
This is because ruff-lsp [depends on the python package of ruff](https://github.com/charliermarsh/ruff-lsp/blob/7ae1a6ebde33453214481e8af2554afbd087bba6/pyproject.toml#L38) to ensure that the rust binary is installed when using pip.

This means that the ruff repo/cargo package is now referenced in 2 separate packages, [ruff](https://github.com/NixOS/nixpkgs/blob/2abea38e0824edd57a3dcfe02f84e09a3a3734c5/pkgs/development/tools/ruff/default.nix#L10-L20) and [pythonPackages.ruff](https://github.com/ruby0b/nixpkgs/blob/000babf8839c07aecd191ddaed2edf8755481538/pkgs/development/python-modules/ruff/default.nix#L26-L30).
I am unsure if this is a problem.
If it is then it would of course be possible to define ruff as `ruff = with python3Packages; toPythonApplication ruff;` since the binary should be the same anyway (except that the pythonPackages one is [stripped](https://github.com/charliermarsh/ruff/blob/5c987874c48e6ed5d0ef7f9a09c4cb1940bd4018/pyproject.toml#L48)).

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/216841
base-commit: 958dbd6c08c7e276451704409ebc7cb0d8bc94c7
