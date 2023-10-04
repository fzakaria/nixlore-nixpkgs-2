From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cctag: disabled alignment blocks libEigen alignment for reverse dependencies
Date: Wed, 04 Oct 2023 07:06:46 +0000
Message-ID: <258950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258950
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`cctag` is currently compiled with libEigen alignment disabled, although it should be possible to enable in on modern compilers (see https://github.com/alicevision/CCTag/blob/develop/src/CMakeLists.txt#L250). When libEigen alignment are disabled in `cctag`, reverse dependencies that link to `cctag` also need to disable libEigen alignments in order to ensure binary compatibility.

### Steps To Reproduce
Steps to reproduce the behavior:
1. build `cctag`
2. look into `$dev/lib/cmake/CCTag/CCTagTargets.cmake`
3. see these exported definitions: `EIGEN_MAX_ALIGN_BYTES=0;EIGEN_MAX_STATIC_ALIGN_BYTES=0`

### Expected behavior
`cctag` does not export definitions that disable libEigen alignments (e.g. `EIGEN_MAX_ALIGN_BYTES=0;EIGEN_MAX_STATIC_ALIGN_BYTES=0`)

### Additional context
With this being fixed, AliceVision could be compiled with libEigen alignments and `cctag` support here: https://github.com/NixOS/nixpkgs/pull/256115

### Notify maintainers

@hesiod 

### Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-84-generic, Ubuntu, 22.04.3 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.6.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258950
