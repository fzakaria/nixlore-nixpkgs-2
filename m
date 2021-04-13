From: "rien" <rien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jetbrains IDE's segfault whith font ligatures enabled
Date: Tue, 13 Apr 2021 09:31:58 +0000
Message-ID: <119308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119308
X-GitHub-Login: rien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
On the latest nixos-unstable-small, jetbrains idea-ultimate crashes when font ligatures are enabled due to a segfault in the libharfbuzz-library. This library is a dependency of `jetbrains-jdk`.

From the crash log file:
```
# JRE version: OpenJDK Runtime Environment (11.0.10) (build 11.0.10+0-adhoc..source)
# Java VM: OpenJDK 64-Bit Server VM (11.0.10+0-adhoc..source, mixed mode, tiered, compressed oops, g1 gc, linux-amd64)
# Problematic frame:
# C  [libharfbuzz.so.0+0x2ee25]  hb_font_funcs_destroy+0x75
```

**To Reproduce**
Steps to reproduce the behavior:
1. Start idea-ultimate
2. Go to Editor > Font and enable ligatures
2. Open a project
3. Open a file
3. The editor crashes and exits

I was able to open an empty project without files. Once I created a file it crashed. I think this might have something to do with the rendering of font ligatures.

This also occurs when trying to open the editor font settings (not the normal font settings).

**Expected behavior**
Intellij IDEA Ultimate should be able to open files normally.

**Screenshots**
The last screen before the program exits:
![image](https://user-images.githubusercontent.com/3226995/114530573-5a83cf00-9c4b-11eb-90d3-a0a09c24be10.png)

**Additional context**
I am running the Fira Code font which has ligatures.

**Notify maintainers**
@edwtjo @Mic92 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.11, NixOS, 21.05.20210411.7644480 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210326_dd77f71`
 - channels(rien): `""`
 - nixpkgs: `/etc/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: pkgs.jetbrains-jdk
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119308
