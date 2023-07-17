From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The dlib Python package does not respect `cudaSupport` from the given dlib library derivation
Date: Mon, 17 Jul 2023 00:38:33 +0000
Message-ID: <243880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243880
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The Dlib Python package [sets build flags](https://github.com/NixOS/nixpkgs/blob/8acef304efe70152463a6399f73e636bcc363813/pkgs/development/python-modules/dlib/default.nix#L28) in a different way to [the library](https://github.com/NixOS/nixpkgs/blob/8acef304efe70152463a6399f73e636bcc363813/pkgs/development/libraries/dlib/default.nix#L25).

It does not add the flag to enable CUDA support, even if the library derivation has been configured to do so.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build `python3Packages.dlib`
2. Note that `dlib.DLIB_USE_CUDA` is false, even though the `dlib` derivation has CUDA enabled

### Expected behavior
The CUDA setting should be preserved.

### Additional context
The way that `python3Packages.dlib` inherits values from `dlib` is very problematic in general. Notably, the link to the derivation source code from search.nixos.org goes to the wrong place.

### Notify maintainers

@Ma27 @christopherpoole

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 5.10.104-tegra, Ubuntu, 20.04.6 LTS (Focal Fossa), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.16.1`
 - channels(root): `"jetpack, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243880
