From: "williballenthin" <williballenthin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3*Packages.unicorn fails to build on aarch64-darwin
Date: Mon, 21 Mar 2022 21:58:03 +0000
Message-ID: <165181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165181
X-GitHub-Login: williballenthin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `unicorn` python package fails to build on aarch64-darwin with the error: 

```
unicorn-2.0.0rc5.post1-py2.py3-none-macosx_10_6_arm64.whl is not a supported wheel on this platform.
```

### Steps To Reproduce
Steps to reproduce the behavior:

```console
❯ nix-shell -p python37Packages.unicorn
this derivation will be built:
  /nix/store/5r7v7mnvaazak685x84anb1a49w5ywrr-python3.7-unicorn-2.0.0-rc5.drv
building '/nix/store/5r7v7mnvaazak685x84anb1a49w5ywrr-python3.7-unicorn-2.0.0-rc5.drv'...
[...]
/private/tmp/nix-build-python3.7-unicorn-2.0.0-rc5.drv-0/source/bindings/python/dist /private/tmp/nix-build-python3.7-unicorn-2.0.0-rc5.drv-0/source/bindings/python
ERROR: unicorn-2.0.0rc5.post1-py2.py3-none-macosx_10_6_arm64.whl is not a supported wheel on this platform.
error: builder for '/nix/store/5r7v7mnvaazak685x84anb1a49w5ywrr-python3.7-unicorn-2.0.0-rc5.drv' failed with exit code 1;
       last 10 log lines:
       > adding 'unicorn-2.0.0rc5.post1.dist-info/METADATA'
       > adding 'unicorn-2.0.0rc5.post1.dist-info/WHEEL'
       > adding 'unicorn-2.0.0rc5.post1.dist-info/top_level.txt'
       > adding 'unicorn-2.0.0rc5.post1.dist-info/RECORD'
       > removing build/bdist.macosx-10.6-arm64/wheel
       > Finished executing setuptoolsBuildPhase
       > installing
       > Executing pipInstallPhase
       > /private/tmp/nix-build-python3.7-unicorn-2.0.0-rc5.drv-0/source/bindings/python/dist /private/tmp/nix-build-python3.7-unicorn-2.0.0-rc5.drv-0/source/bindings/python
       > ERROR: unicorn-2.0.0rc5.post1-py2.py3-none-macosx_10_6_arm64.whl is not a supported wheel on this platform.
       For full logs, run 'nix log /nix/store/5r7v7mnvaazak685x84anb1a49w5ywrr-python3.7-unicorn-2.0.0-rc5.drv'.
```

### Expected behavior
Package builds.

### Notify maintainers
@bennofs @ris

### Metadata

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.4.0, macOS 12.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.7.0`
 - channels(user): `"home-manager, unstable"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/165181
