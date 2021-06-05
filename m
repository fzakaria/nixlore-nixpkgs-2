From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gradle has poor handling of Java versions
Date: Sat, 05 Jun 2021 16:48:47 +0000
Message-ID: <125819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125819
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The `gradle` package sets `JAVA_HOME` to `jdk`, which is Java 8. This means that compilation and Gradle itself will use that version of Java, which is problematic since both projects and Gradle plugins may be using newer versions of Java.

**To Reproduce**
Steps to reproduce the behavior:
1. Build a project with Gradle that requires a newer version of Java.

**Expected behavior**
I expect there to be a clear way to handle needed Java versions.

**Additional context**
There are several workarounds here. Newer versions of Java can be configured as Gradle [toolchains](https://docs.gradle.org/current/userguide/toolchains.html), but that doesn't help for plugins, and is somewhat ugly (since toolchains can only be configured via dotfiles or command-line arguments). Alternatively, the Gradle package can be overridden, but this is somewhat ugly and non-trivial with the new Nix CLI.
However, this problem is complicated by the fact that many projects will expect a Java 8 compiler. A solution could be to run Gradle itself with the latest packaged version of Java and to have support for Gradle toolchains to use multiple compiler versions.

**Notify maintainers**

@lorenzleutgeb

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.37, NixOS, 21.05.20210531.d25ea6a (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210529_1f39092`
 - channels(root): `"nixos-21.03pre250162.34ad166a830, unstable-21.03pre250162.34ad166a830"`
 - channels(leo60228): `"unstable-21.03pre248170.007126eef72"`
 - nixpkgs: `/nix/store/wxq267m1smpj631y19qpdyn82l8mnj90-source`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: gradle gradle_4 gradle_4_10 gradle_5 gradle_6 gradle_7
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125819
