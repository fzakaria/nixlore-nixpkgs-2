From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lutris: crashes when trying to open a file selection dialog
Date: Tue, 16 Jun 2020 22:34:04 +0000
Message-ID: <90645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90645
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When attempting to open a file selection dialog of some sort, Lutris reproducibly crashes. This is necessary for some installers, which eg. expect you to supply your own installer file.

**To Reproduce**
Steps to reproduce the behavior:
1. Run `lutris -i repro.yaml` (see below for `repro.yaml` contents)
2. Select "Test" as install source
3. Click "Install" with the default installation directory
4. Click "Browse..." when instructed
5. :boom:

`repro.yaml`:
```yaml
name: NixOS crash repro
game_slug: nixos-crash-repro
version: Test
slug: nixos-crash-repro
runner: wine

script:
  files:
    - archive: N/A:Click "Browse..."
  game:
    exe: $GAMEDIR/foo
  installer:
    - extract:
        file: archive
        dst: $GAMEDIR/foo/
```
**Expected behavior**
Should produce a file selection dialog

**Screenshots**
```
2020-06-17 00:20:11,973: Package 'distro' unavailable. Unable to read Linux distribution
/usr/bin/ldconfig: Can't open cache file /nix/store/qvf11lymvw6n8g66xgj1wsm28z1viqdv-glibc-2.30/etc/ld.so.cache
: No such file or directory
2020-06-17 00:20:11,990: Failed to get libraries from ldconfig: Command '['/usr/bin/ldconfig', '-p']' returned non-zero exit status 1.
2020-06-17 00:20:12,297: Running Lutris 0.5.5
2020-06-17 00:20:12,297: Using X.Org
2020-06-17 00:20:12,297: Running Mesa driver 19.3.3 on AMD NAVI10 (DRM 3.35.0, 5.4.46, LLVM 9.0.1) (0x731f)
2020-06-17 00:20:12,298: GPU: 1002:731F 1DA2:E409 using amdgpu drivers
2020-06-17 00:20:12,298: i386 libGL.so.1 missing (needed by opengl)
2020-06-17 00:20:12,298: x86_64 libGL.so.1 missing (needed by opengl)
2020-06-17 00:20:12,298: i386 libvulkan.so.1 missing (needed by vulkan)
2020-06-17 00:20:12,298: x86_64 libvulkan.so.1 missing (needed by vulkan)
WARNING: radv is not a conformant vulkan implementation, testing use only.
2020-06-17 00:20:12,332: Vulkan is supported
2020-06-17 00:20:12,334: Updating DXVK versions
2020-06-17 00:20:12,484: Connected to lutris.net as joepie91
^[[2~2020-06-17 00:20:18,656: Getting runner information for wine
2020-06-17 00:20:18,735: Downloading file 1 of 1

(.lutris-wrapped:30185): GLib-GIO-ERROR **: 00:20:20.477: No GSettings schemas are installed on the system
Trace/breakpoint trap (core dumped)
```
**Additional context**
Desktop environment: KDE Plasma. Guessing this is yet another GNOME library break.

**Notify maintainers**

@Chiiruno

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.46, NixOS, 20.03.2157.db31e48c5c8 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.6`
 - channels(sven): `""`
 - channels(root): `"nixos-20.03.2157.db31e48c5c8"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Note: I am using Lutris __installed from `unstable`__. Lutris on the `20.03` branch is *differently* broken, and just gets stuck on trying to connect to lutris.net, when trying to run the repro case. However, since the "Browse..." button for GOG installation directories works fine there, I suspect that it's only `unstable` which has this issue.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: lutris
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90645
