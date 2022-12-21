From: "utybo" <utybo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `gradle`'s toolchain support does not work with IntelliJ IDEA
Date: Wed, 21 Dec 2022 22:04:53 +0000
Message-ID: <207153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207153
X-GitHub-Login: utybo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When using the `gradle` with the `javaToolchains` option, toolchains are set up in a way that is not compatible with IntelliJ IDEA or any other tool that does not make use of a binary to launch Gradle. When using the built Gradle instance in IntelliJ IDEA, IDEA does not use the chosen toolchain settings at all.

### Steps To Reproduce

Steps to reproduce the behavior:

1. Create a directory with the following files:

#### shell.nix
```nix
{ pkgs ? import <nixpkgs> { } }:

let
  unstable = import (fetchTarball https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz) { };
in

pkgs.mkShell {
  nativeBuildInputs = [
    (unstable.gradle.override {
      javaToolchains = [ unstable.jdk11 unstable.jdk17 ];
    })
  ];
}
```
#### settings.gradle
```gradle
include 'proj1', 'proj2'
```
#### proj1/build.gradle
```gradle
plugins {
	id 'java'
}

java {
    toolchain {
        languageVersion = JavaLanguageVersion.of(11)
    }
}
```
#### proj1/src/main/java/Hello.java
```java
class Hello {
    public static void main(String[] args) {
        System.out.println("Hello, world!");
    }
}
```
#### proj2/build.gradle
```gradle
plugins {
	id 'java'
}

java {
    toolchain {
        languageVersion = JavaLanguageVersion.of(17)
    }
}
```
#### proj2/src/main/java/Hello.java
```java
class Hello {
    public static void main(String[] args) {
        System.out.println("Hello, world!");
    }
}
```
(example repository TODO)

2. Enter a nix shell (`nix-shell`)
3. Run `gradle build`. Everything works.
4. Run `which gradle` to retrieve the path to the gradle install in the nix store, e.g. `/nix/store/abcd-gradle/bin/gradle`
5. Open IntelliJ IDEA (e.g. `jetbrains.idea-community`) to the created directory. At this point, importing will fail in any case because IDEA will launch a "vanilla" Gradle that provisions non-Nix-compatible JDKs.
6. Change the Gradle install directory to the one found with `which`: open settings (`Ctrl+Alt+S`), go to "Build, Execution, Deployment" -> "Build Tools" -> "Gradle". In the "Use Gradle from" field, choose "Specified location" and input `/nix/store/abcd-gradle/lib/gradle` (note the *lib* instead of *bin*)
7. At this point, the sync will fail again with the same error

The errors will usually be something about a JDK not being probed due to a "file not found" error.

### Expected behavior

IntelliJ IDEA is able to import the project because we pointed it to the correct `gradle` installation path.

### Context and workaround

For more context, this seems to be because IntelliJ IDEA does not use the executable binary (which sets up toolchains via environment variables) at all. However, both IntelliJ IDEA and the executable will pick up [Gradle properties](https://docs.gradle.org/current/userguide/build_environment.html#sec:gradle_configuration_properties) specified in a `gradle.properties` file in the "Gradle install directory".  In our case, this special directory is `/nix/store/abcd-gradle/lib/gradle`, so we can put a custom file in `/nix/store/abcd-gradle/lib/gradle/gradle.properties`

TL;DR:

|  | CLI | IntelliJ IDEA |
|---|---|---|
| Wrapper executable | Works | Does not work |
| `gradle.properties` | Works | Works |

You can use the following `shell.nix` as a workaround:
```nix
{ pkgs ? import <nixpkgs> { } }:

let
  unstable = import (fetchTarball https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz) { };
  toolchains = [ unstable.jdk11 unstable.jdk17 ];
in

pkgs.mkShell {
  nativeBuildInputs = [
    (unstable.gradle.overrideAttrs (curr: old: {
      fixupPhase = old.fixupPhase + ''
        cat > $out/lib/gradle/gradle.properties <<EOF
        org.gradle.java.installations.paths=${pkgs.lib.concatStringsSep "," toolchains}
        EOF
      '';
    }))
  ];
}
```
Note that here we're using a variable in a `let ... in` block, but the package could be adapted to use the existing `javaToolchains` option.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

I don' tthink this is related but here you go:
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.83, NixOS, 22.11 (Raccoon), 22.11.1008.0938d73bb14`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos-22.11"`
 - channels(matthieu): `"home-manager-22.11.tar.gz, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/207153
