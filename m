From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `runInLinuxVM` fails if `/dev/kvm` is not world-read-writable like it is in NixOS
Date: Tue, 25 May 2021 12:08:32 +0000
Message-ID: <124371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124371
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


**Describe the bug**

On NixOS and some other Linux distributions like Fedora `/dev/kvm` is world-read-writable:
```
$ ls -alh /dev/kvm
crw-rw-rw- 1 root kvm 10, 232 May 21 14:59 /dev/kvm
```

This is not the case on other systems like Ubuntu and others from the Debian family, which instruct their users to get access to `/dev/kvm` by adding user accounts to the `kvm` group:

```
$ ls -alh /dev/kvm
crw-rw----+ 1 root kvm 10, 232 Mai 25 12:05 /dev/kvm
```

When building a derivation that uses `runInLinuxVM`, like for example NixOS Tests or `make-disk-image.nix` on such systems with Multi-User Nix and KVM installed, the build fails with an error message similar to this when booting the VM:
```
pia # Could not access KVM kernel module: Permission denied
pia # qemu-system-x86_64: failed to initialize kvm: Permission denied
```

To fix this users might try to add the `nixbld` users to the `kvm` group, which has no effect because of the build sandbox.

The only effective fix seems to be changing the permissions for `/dev/kvm` to be world-read-writable:
```
# chmod o+rw /dev/kvm
```

This fix is difficult to find for users that are not already very familiar with KVM (like me).

**Proposed fix**

Nix should detect the situation where a build is run in the sandbox and the permissions for `/dev/kvm` are going to lead to a failure and emit a warning or build error that points people towards a working fix they can manually run.

Potentially it would even be possible/desirable for the build to proceed without KVM/hardware acceleration, but I'm not sure because of the terrible performance impact.

**To Reproduce**
Steps to reproduce the behavior:
1. On a system that supports hardware virtualization
2. Install ubuntu or another affected distro
3. Install KVM (see for example https://help.ubuntu.com/community/KVM/Installation)
4. Install Multi-User Nix
5. build a derivation that uses `runInLinuxVM`

You can also manually change the permissions to `/dev/kvm` to reproduce the issue.

**Expected behavior**

A more user-friendly failure mode, like what I wrote under proposed fix.

**Additional context**
There are also documented examples of other users running into this:
https://logs.nix.samueldr.com/nixos/2019-03-27#2075826
and maybe also https://github.com/NixOS/nixpkgs/pull/118630#issuecomment-815003473

There is some relevant discussion here about the security impact of that permission change:
https://github.com/systemd/systemd/pull/5597

**Notify maintainers**
@samueldr
@cleverca22

There are a lot of other people in git blame. I added you two for now. Hope that's OK.

Maintainer information:

```yaml
# a list of nixpkgs attributes affected by the problem
attribute: runInLinuxVM
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/124371
