From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: JRE writes "Duplicate cpuset controllers detected." to stdout in a FHSUserEnv
Date: Mon, 07 Mar 2022 15:28:11 +0000
Message-ID: <163164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163164
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

In a `nix-shell` sessions using `buildFHSUserEnv`, any invocation of `java` (even `java -version`) will write an error to `stdout`:
```
$ java -version 
[0.001s][warning][os,container] Duplicate cpuset controllers detected. Picking /sys/fs/cgroup/cpuset, skipping /host/sys/fs/cgroup/cpuset.
openjdk version "17.0.1" 2021-10-19
OpenJDK Runtime Environment (build 17.0.1+12-nixos)
OpenJDK 64-Bit Server VM (build 17.0.1+12-nixos, mixed mode, sharing)
```
(the first line goes to `stdout`, the rest to `stderr`.

This causes problems when the `stdout` is supposed to be interpreted by another tool in some pipeline.

### Steps To Reproduce

Use this `shell.nix`:
```
{ pkgs ? import <nixpkgs> {} }:

(pkgs.buildFHSUserEnv {
  name = "test";

  targetPkgs = pkgs: [
    pkgs.jdk
  ];
  
}).env
```
### Expected behavior

Warnings/errors should go to `stderr`

### Additional context

The 'real' bug is in OpenJDK, and it has been reported upstream as https://bugs.openjdk.java.net/browse/JDK-8270087 but closed as not reproducible. I'm pretty sure they didn't reproduce the warning at all (and consequently didn't see it get reported on `stdout` instead of `stderr`).

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.5, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0`
 - channels(root): `"nixos-20.03pre194293.2436c27541b"`
 - nixpkgs: `/home/aengelen/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/163164
