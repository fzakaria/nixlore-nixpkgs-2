From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `pythonRelaxDepsHook` fails to find the appropriate wheel file
Date: Fri, 28 Oct 2022 20:28:45 +0000
Message-ID: <198342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198342
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

As discovered in https://github.com/NixOS/nixpkgs/pull/198321, `pythonRelaxDepsHook` has a very specific method of selecting `*.whl` files:
https://github.com/NixOS/nixpkgs/blob/15491e727dbde6cd4d1c9b1579d64164dd8054df/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.sh#L63-L68
and this is problematic in derivations where -- for whatever reason -- the whl file naming deviates from this unofficial convention. For example, in `tensorflow-bin` the `pname` is "tensorflow", but the whl file is named "tensorflow_cpu-2.9.1-cp310-cp310-manylinux_2_17_x86_64.manylinux2014_x86_64.whl" which doesn't match against `pythonRelaxDepsHook`'s whl file search.

### Steps To Reproduce
Steps to reproduce the behavior:
1. try to build `python3Packages.tensorflow-bin` from commit https://github.com/NixOS/nixpkgs/pull/198321/commits/627246f4f923490ffe152f5dcaee268d9eda0bca on PR https://github.com/NixOS/nixpkgs/pull/198321.

### Expected behavior
`pythonRelaxDepsHook` to work.

### Screenshots
n/a

### Additional context
n/a

### Notify maintainers

@thiagokokada

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.0-1092-gcp, Ubuntu, 18.04.6 LTS (Bionic Beaver), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(sam.ainsworth): `"home-manager, nixgl"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/198342
