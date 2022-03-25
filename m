From: "brecert" <brecert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kotlin-native: attempts to fetch dependencies from the network
Date: Fri, 25 Mar 2022 22:10:07 +0000
Message-ID: <165794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165794
X-GitHub-Login: brecert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`kotlin-native` attempts to fetch prebuilt binaries for its first run, this fails due to nix's restrictions on network access in derivations.

### Steps To Reproduce
Steps to reproduce the behavior:
1. create a derivation that looks something like
```nix
{
  nativeBuildInputs = [ pkgs.kotlin-native ];
  buildPhase = ''
    kotlinc-native ./example.kt
  '';
}
```
2. attempt to build the derivation

### Log
```console
❯ nix log /nix/store/3bb44kbb6wh9f2samqp08mckbn17r28z-question-kotlin.drv
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/yckqrqrl0vv7843rg5idaasna89xhizd-question-kotlin
source root is question-kotlin
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Downloading native dependencies (LLVM, sysroot etc). This is a one-time action performed only on the first run of the compiler.
Cannot download a dependency: java.net.UnknownHostException: download.jetbrains.com
Waiting 3.0 sec and trying again (attempt: 2/10).
Cannot download a dependency: java.net.UnknownHostException: download.jetbrains.com
Waiting 6.0 sec and trying again (attempt: 3/10).
Cannot download a dependency: java.net.UnknownHostException: download.jetbrains.com
Waiting 9.0 sec and trying again (attempt: 4/10).
Cannot download a dependency: java.net.UnknownHostException: download.jetbrains.com
```

### Expected behavior
I expected `kotlin-native` to not fail to download or fetch when used in a derivation.

### Notify maintainers
@fabianhjr 

### Metadata

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.60.1-microsoft-standard-WSL2, Debian GNU/Linux, 9 (stretch)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0pre20211217_6e6e998`
 - channels(bree): `"home-manager, nixpkgs"`
 - nixpkgs: `/home/bree/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/165794
