From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hadoop doesn't build: can't find file to patch at input line 16
Date: Tue, 28 Sep 2021 05:56:58 +0000
Message-ID: <139690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139690
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
building '/nix/store/k0bxs8gfgg07qj9njfrimaqp1gp4d4pl-hadoop-2.7.7-bin.drv'...
unpacking sources
unpacking source archive /nix/store/zfpzqp8h6g7smw5m2jqvxhdx56hfb90g-hadoop-2.7.7-src.tar.gz
source root is hadoop-2.7.7-src
setting SOURCE_DATE_EPOCH to timestamp 1530878015 of file hadoop-2.7.7-src/hadoop-yarn-project/CHANGES.txt
patching sources
applying patch /nix/store/9vyjbpcg72zsjvpblnqhlx9igv862d1s-2886.patch
patching file hadoop-common-project/hadoop-common/src/main/native/src/exception.c
can't find file to patch at input line 16
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|--- a/hadoop-hdfs-project/hadoop-hdfs-native-client/src/CMakeLists.txt
|+++ b/hadoop-hdfs-project/hadoop-hdfs-native-client/src/CMakeLists.txt
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
1 out of 1 hunk ignored
error: builder for '/nix/store/k0bxs8gfgg07qj9njfrimaqp1gp4d4pl-hadoop-2.7.7-bin.drv' failed with exit code 1;
       last 10 log lines:
       > Perhaps you used the wrong -p or --strip option?
       > The text leading up to this was:
       > --------------------------
       > |--- a/hadoop-hdfs-project/hadoop-hdfs-native-client/src/CMakeLists.txt
       > |+++ b/hadoop-hdfs-project/hadoop-hdfs-native-client/src/CMakeLists.txt
       > --------------------------
       > File to patch:
       > Skip this patch? [y]
       > Skipping patch.
       > 1 out of 1 hunk ignored
       For full logs, run 'nix log /nix/store/k0bxs8gfgg07qj9njfrimaqp1gp4d4pl-hadoop-2.7.7-bin.drv'.
error: 1 dependencies of derivation '/nix/store/86sw1mbw6pb00fvlpk4rw1w5lmyqkb6z-hadoop-2.7.7.drv' failed to build
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `cd ~/nixpkgs`
2. `nix-build -A hadoop`

### Expected behavior

### Screenshots

### Additional context

### Notify maintainers

@volth

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.3-zen1, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210922_bcd73eb`
 - channels(root): `"nixos-21.11pre299825.d8079260a30"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/139690
