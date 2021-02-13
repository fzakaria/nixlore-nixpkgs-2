From: "dottedmag" <dottedmag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-generate-config: is the code for kvm-intel/kvm-amd still needed?
Date: Sat, 13 Feb 2021 09:56:11 +0000
Message-ID: <112983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112983
X-GitHub-Login: dottedmag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`nixos-generate-config` checks CPU features and adds modules `kvm-intel` or `kvm-amd` to `boot.kernelModules` .

**To Reproduce**

Run `nixos-generate-config`, observe `boot.kernelModules` in the generated file.

**Expected behavior**

`udev` loads modules based on the alias embedded in the module, no additional configuration needed.

**Additional context**

The code for `kvm-intel` / `kvm-amd` detection can be traced back to `installer/nixos-hardware-scan.sh` added in Subversion r10221 in 2008.

The commit message does not tell why these modules are singled out.

**Notify maintainers**
@edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/112983
