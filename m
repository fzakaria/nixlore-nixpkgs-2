From: "velartrill" <velartrill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opentoonz broken by upstream openblas
Date: Mon, 23 May 2022 15:43:40 +0000
Message-ID: <174137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174137
X-GitHub-Login: velartrill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
currently nixpkgs uses the system `openblas` library for building opentoonz, instead of the bundled version of `openblas`. however, upstream `openblas` is not compatible with opentoonz -- OT will build "successfully" with it, but attempting to use its "plastic tool" (a core function of the program, i note) will cause the program to crash, with `openblas` complaining

     ** On entry to DTRSV  parameter number  6 had an illegal value

the fix is as simple as deleting `openblas` from the opentoonz `buildInputs` list in [pkgs/applications/graphics/opentoonz/default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/graphics/opentoonz/default.nix)

### Steps To Reproduce
Steps to reproduce the behavior:
1. install opentoonz
2. draw something
3. select the drawn layer, click the "plastic" tool (or press `x`),
4. click "create mesh" in the top toolbar, then click OK
5. make sure "build skeleton" is selected in the top bar, then add at least one vertex point
6. switch to animate mode (or even just click another layer, IME)
7. profit

### Expected behavior
the program continues running, without segfaulting or spewing fortran error messages

### Notify maintainers

@chkno

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.39, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.337635.cbd40c72b26"`
 - channels(lexi): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/174137
