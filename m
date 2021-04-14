From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gradle: Decouple from JDK 8 and support Java Toolchains
Date: Wed, 14 Apr 2021 17:53:22 +0000
Message-ID: <119444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119444
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sets a default Java installation per Gradle version, and allows to specify [Java Toolchains](https://docs.gradle.org/current/userguide/toolchains.html).

Gradle Version | Attribute | Default Java Version | `defaultJava`
---------------|-----------|----------------------|--------------
7.3 | `gradle_7` | 17 | `jdk8`
6.9.1 | `gradle_6` | 11 | `jdk11`
5.6.4 | `gradle_5` | 11 | `jdk11`
4.10.3 | `gradle_4` | 8 | `jdk8`

(see also Gradle's [Compatibility Matrix](https://docs.gradle.org/current/userguide/compatibility.html))

E.g. with `gradle_7.override { javaToolchains = [ jdk8 jdk11 ]; }` I get

```
$ gradle -q javaToolchains

 + Options
     | Auto-detection:     Enabled
     | Auto-download:      Enabled

 + N/A JDK 17.0.1+12-nixos
     | Location:           /nix/store/1vi5p9gliab13jc3v56kz7z78x5bq0da-openjdk-17.0.1+12/lib/openjdk
     | Language Version:   17
     | Vendor:             N/A
     | Is JDK:             true
     | Detected by:        Current JVM

 + OpenJDK 1.8.0_272-b10
     | Location:           /nix/store/4f0d8c9lmj174hz3qvn1qhc70n22bai4-openjdk-8u272-b10
     | Language Version:   8
     | Vendor:             Oracle
     | Is JDK:             true
     | Detected by:        environment variable 'JAVA_TOOLCHAIN_NIX_0'

 + OpenJDK 11.0.12+0-adhoc..source
     | Location:           /nix/store/7r5b2r4kjsbflgxs8sy7i86c1wy773is-openjdk-11.0.12+7
     | Language Version:   11
     | Vendor:             Oracle
     | Is JDK:             true
     | Detected by:        environment variable 'JAVA_TOOLCHAIN_NIX_1'
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/119444
base-commit: bb553ddce58785da0291d94de86f7ca1d929775d
