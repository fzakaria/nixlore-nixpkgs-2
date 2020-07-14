From: "Staff-d" <Staff-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "boost::bad_format_string" exception when using a flake to build a python package
Date: Tue, 14 Jul 2020 17:30:49 +0000
Message-ID: <93133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93133
X-GitHub-Login: Staff-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've created a small, nonsensical python library to test the new, experimental flakes. 
It fails to build as soon as I enable a pylint, or in fact, any other tool like `pytest-cov` that requires an `addopts` entry in the `setup.cfg`. I'd love to fix this bug myself but the error message is really generic. 

**To Reproduce**
Steps to reproduce the behavior:
1. Checkout the "bug-report" branch from my [project]( https://github.com/Staff-d/flakey-lib/tree/bug-report)
2. Execute `nix --experimental-features 'nix-command flakes' build` in the root folder
3. Observe the following error message `error: boost::bad_format_string: format-string is ill-formed`
4. Remove the `tools:pytest` section from the [setup.cfg](https://github.com/Staff-d/flakey-lib/blob/bug-report/flakey_lib/setup.cfg#L4) and execute `nix build` again. It succeeds.

**Expected behavior**
I expect nix-build to work even when a `tools` section is present in the setup.cfg.

**Notify maintainers**
@edolstra 

**Metadata**
`nix-shell -p nix-info --run "nix-info -m"`
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/pb3ldd73g4izhvd0k4bj76if9zws2a72-nix-info
copying path '/nix/store/pb3ldd73g4izhvd0k4bj76if9zws2a72-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-106-generic, Linux Mint, 19.1 (Tessa)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20200622_334e26b`
 - channels(sebastian): `"nixpkgs-20.09pre216190.6b6f9d769a5"`
 - nixpkgs: `/home/sebastian/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93133
