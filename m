From: "davesmith00000" <davesmith00000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sbt pkg does not use prescribed JDK instance
Date: Tue, 16 Aug 2022 08:25:42 +0000
Message-ID: <186913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186913
X-GitHub-Login: davesmith00000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If you create a simple nix shell description that include `pkgs.sbt` and `pkgs.jdk11` where the host system has `jdk17` installed, `jdk17` is used by sbt instead of `jdk11`.

The issue is described [here](https://github.com/leigh-perry/nix-setup/issues/5) by someone else I believe who knows more about nix than I do!

### Steps To Reproduce
Steps to reproduce the behavior:
1. On a machine with JDK 17 installed.
2. Create a nix-shell file
3. Add the sbt and jdk11 pkgs
4. Launch the nix-shell

### Expected behavior
Once inside the shell, checking JAVA_HOME will correctly point to JDK11 in the nix-store. Entering `sbt` on the command line will fire up the sbt console, and one of the first lines will read:

`[info] welcome to sbt 1.6.1 (Azul Systems, Inc. Java 17.0.3)`

Where it should say:

`[info] welcome to sbt 1.6.1 (Azul Systems, Inc. Java 11.0.11)`

### Screenshots
N/A

### Additional context
I am not good at Nix yet 😄, but I've managed to bodge a local fix for my nix-shell by doing the following:

```
  buildInputs =
    let
      sbtWithJRE = pkgs.sbt.overrideAttrs (finalAttrs: previousAttrs: {
        postPatch = '''';
      });
    in
      [
        pkgs.jdk11
        sbtWithJRE
      ];
```

Essentially (I think) removing this line from the pkg:
https://github.com/NixOS/nixpkgs/blob/nixos-22.05/pkgs/development/tools/build-managers/sbt/default.nix#L18

### Notify maintainers
@nequissimus

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
these 2 paths will be fetched (0.01 MiB download, 0.14 MiB unpacked):
  /nix/store/d1nci0syj7sn38bz157z49z5p34yl1gz-nix-info
  /nix/store/dqwlzb1jb51padp3f09nj470kfy96yha-DarwinTools-1
copying path '/nix/store/dqwlzb1jb51padp3f09nj470kfy96yha-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/d1nci0syj7sn38bz157z49z5p34yl1gz-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.4.0, macOS 12.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.10.3`
 - channels(dave): `"home-manager-22.05.tar.gz"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/186913
