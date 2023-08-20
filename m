From: "liketechnik" <liketechnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ripgrep-all
Date: Sun, 20 Aug 2023 14:55:18 +0000
Message-ID: <250306.c1685304938@nixpkgs.nixlore.dev>
In-Reply-To: <250306@nixpkgs.nixlore.dev>
References: <250306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250306#issuecomment-1685304938
X-GitHub-Login: liketechnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me the patch fails to apply cleanly on current (unstable) nixpkgs:

  Build log
```
all-0.9.6.drv^*'
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/kfq2v7zln6bsarfch48kq7nrllmhzh9v-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/blwmdx1gqrdb8yfd29617plx1lm4jkci-ripgrep-all-0.9.6-vendor.tar.gz
Finished cargoSetupPostUnpackHook
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/fnpvgw7mpg6g39zf5y504lpb368dwad4-020000cc77d0d63c5a7b2871e6f22550b4dbc1a0.patch
can't find file to patch at input line 21
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|From 020000cc77d0d63c5a7b2871e6f22550b4dbc1a0 Mon Sep 17 00:00:00 2001
|From: phiresky <phireskyde+git@gmail.com>
|Date: Thu, 26 Aug 2021 14:54:42 +0200
|Subject: [PATCH] fixes to postprocessing
|
|---
| src/adapters/custom.rs   |   2 +-
| src/adapters/postproc.rs | 123 ++++++++++++++++++++++++++++++++++-----
| src/adapters/spawning.rs |   4 --
| src/adapters/zip.rs      |   2 +-
| src/bin/rga-preproc.rs   |  10 +++-
| src/caching_writer.rs    |   2 +-
| src/pipe.rs              |   1 -
| src/preproc_cache.rs     |  15 +++--
| 8 files changed, 129 insertions(+), 30 deletions(-)
|
|diff --git a/src/adapters/custom.rs b/src/adapters/custom.rs
|index b320a572..b2975167 100644
|--- a/src/adapters/custom.rs
|+++ b/src/adapters/custom.rs
--------------------------
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/kfq2v7zln6bsarfch48kq7nrllmhzh9v-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/blwmdx1gqrdb8yfd29617plx1lm4jkci-ripgrep-all-0.9.6-vendor.tar.gz
Finished cargoSetupPostUnpackHook
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/fnpvgw7mpg6g39zf5y504lpb368dwad4-020000cc77d0d63c5a7b2871e6f22550b4dbc1a0.patch
can't find file to patch at input line 21
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|From 020000cc77d0d63c5a7b2871e6f22550b4dbc1a0 Mon Sep 17 00:00:00 2001
|From: phiresky <phireskyde+git@gmail.com>
|Date: Thu, 26 Aug 2021 14:54:42 +0200
|Subject: [PATCH] fixes to postprocessing
|
|---
| src/adapters/custom.rs   |   2 +-
| src/adapters/postproc.rs | 123 ++++++++++++++++++++++++++++++++++-----
| src/adapters/spawning.rs |   4 --
| src/adapters/zip.rs      |   2 +-
| src/bin/rga-preproc.rs   |  10 +++-
| src/caching_writer.rs    |   2 +-
| src/pipe.rs              |   1 -
| src/preproc_cache.rs     |  15 +++--
| 8 files changed, 129 insertions(+), 30 deletions(-)
|
|diff --git a/src/adapters/custom.rs b/src/adapters/custom.rs
|index b320a572..b2975167 100644
|--- a/src/adapters/custom.rs
|+++ b/src/adapters/custom.rs
--------------------------
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/kfq2v7zln6bsarfch48kq7nrllmhzh9v-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/blwmdx1gqrdb8yfd29617plx1lm4jkci-ripgrep-all-0.9.6-vendor.tar.gz
Finished cargoSetupPostUnpackHook
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/fnpvgw7mpg6g39zf5y504lpb368dwad4-020000cc77d0d63c5a7b2871e6f22550b4dbc1a0.patch
can't find file to patch at input line 21
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|From 020000cc77d0d63c5a7b2871e6f22550b4dbc1a0 Mon Sep 17 00:00:00 2001
|From: phiresky <phireskyde+git@gmail.com>
|Date: Thu, 26 Aug 2021 14:54:42 +0200
|Subject: [PATCH] fixes to postprocessing
|
|---
| src/adapters/custom.rs   |   2 +-
| src/adapters/postproc.rs | 123 ++++++++++++++++++++++++++++++++++-----
| src/adapters/spawning.rs |   4 --
| src/adapters/zip.rs      |   2 +-
| src/bin/rga-preproc.rs   |  10 +++-
| src/caching_writer.rs    |   2 +-
| src/pipe.rs              |   1 -
| src/preproc_cache.rs     |  15 +++--
| 8 files changed, 129 insertions(+), 30 deletions(-)
|
|diff --git a/src/adapters/custom.rs b/src/adapters/custom.rs
|index b320a572..b2975167 100644
|--- a/src/adapters/custom.rs
|+++ b/src/adapters/custom.rs
--------------------------
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/kfq2v7zln6bsarfch48kq7nrllmhzh9v-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/blwmdx1gqrdb8yfd29617plx1lm4jkci-ripgrep-all-0.9.6-vendor.tar.gz
Finished cargoSetupPostUnpackHook
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/fnpvgw7mpg6g39zf5y504lpb368dwad4-020000cc77d0d63c5a7b2871e6f22550b4dbc1a0.patch
can't find file to patch at input line 21
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|From 020000cc77d0d63c5a7b2871e6f22550b4dbc1a0 Mon Sep 17 00:00:00 2001
|From: phiresky <phireskyde+git@gmail.com>
|Date: Thu, 26 Aug 2021 14:54:42 +0200
|Subject: [PATCH] fixes to postprocessing
|
|---
| src/adapters/custom.rs   |   2 +-
| src/adapters/postproc.rs | 123 ++++++++++++++++++++++++++++++++++-----
| src/adapters/spawning.rs |   4 --
| src/adapters/zip.rs      |   2 +-
| src/bin/rga-preproc.rs   |  10 +++-
| src/caching_writer.rs    |   2 +-
| src/pipe.rs              |   1 -
| src/preproc_cache.rs     |  15 +++--
| 8 files changed, 129 insertions(+), 30 deletions(-)
|
|diff --git a/src/adapters/custom.rs b/src/adapters/custom.rs
|index b320a572..b2975167 100644
|--- a/src/adapters/custom.rs
|+++ b/src/adapters/custom.rs
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
1 out of 1 hunk ignored
can't find file to patch at input line 34
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|diff --git a/src/adapters/postproc.rs b/src/adapters/postproc.rs
|index cbca91d1..00482001 100644
|--- a/src/adapters/postproc.rs
|+++ b/src/adapters/postproc.rs
```
---
