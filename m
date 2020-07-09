From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam crashes amdgpu with mesa 20.0.8
Date: Thu, 09 Jul 2020 19:11:54 +0000
Message-ID: <92807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92807
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

**To Reproduce**
Steps to reproduce the behavior:
1. run steam on nixos-unstable
2. entire display freezes up, leaving only the mouse able to move

`dmesg` output:
```
[drm:amdgpu_dm_atomic_commit_tail [amdgpu]] *ERROR* Waiting for fences timed out!
[drm:amdgpu_dm_atomic_commit_tail [amdgpu]] *ERROR* Waiting for fences timed out!
[drm:amdgpu_job_timedout [amdgpu]] *ERROR* ring gfx_0.0.0 timeout, but soft recovered
show_signal_msg: 24 callbacks suppressed
GpuWatchdog[27365]: segfault at 0 ip 00007f271e83623d sp 00007f27038c5760 error 6 in libcef.so[7f271aab0000+69a4000]
Code: 00 79 09 48 8b 7d a0 e8 01 80 c1 02 41 8b 85 00 01 00 00 85 c0 0f 84 ab 00 00 00 49 8b 45 00 4c 89 ef be 01 00 00 00 ff 50 58 <c7> 04 25 00 00 00 00 37 13 00 00 c6 05 a1 a5 37 03 01 80 bd 7f ff
[drm:amdgpu_job_timedout [amdgpu]] *ERROR* ring gfx_0.0.0 timeout, but soft recovered
[drm:amdgpu_job_timedout [amdgpu]] *ERROR* ring gfx_0.0.0 timeout, but soft recovered
[drm:amdgpu_job_timedout [amdgpu]] *ERROR* ring gfx_0.0.0 timeout, but soft recovered
```
**Additional context**
amdgpu is able to recover and not require a hard reboot on kernel 5.7.7, but not on 5.4.50. this doesn't affect the crash happening in the first place, though.

overriding `hardware.opengl.package{,32}` with `mesa-20.1.3` does fix the issue on my machine

**Notify maintainers**
@primeos @vcunat

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.7, NixOS, 20.09pre-git (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `""`
 - channels(ash): `"nixos-19.09-19.09.809.5000b1478a1"`
 - nixpkgs: `/nix/store/3v5m83bfhwjy0k2y4yblh01cvqv00igr-nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
 - mesa
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/92807
