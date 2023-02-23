From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: unblob
Date: Thu, 23 Feb 2023 12:25:08 +0000
Message-ID: <217836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217836
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

I am a maintainer of unblob, an accurate, fast, and easy-to-use extraction suite. It parses unknown binary blobs for more than 30 different archive, compression, and file-system formats, extracts their content recursively, and carves out unknown chunks that have not been accounted for.

**Metadata**

* homepage URL: https://unblob.org
* source URL: https://github.com/onekey-sec/unblob
* license: MIT
* platforms: linux, darwin

---

I'd like to add this package to nixpkgs. We already set-up a [flake](https://github.com/onekey-sec/unblob/blob/main/flake.nix) for this package that can build it with all of its dependencies. These dependencies that need to be added as well:

- [x] [`sasquatch`*](https://github.com/onekey-sec/sasquatch): squashfs-tools with support for non-standard image formats
     There is already a [derivation](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/filesystems/sasquatch/default.nix) in nixpkgs from a fork of its original repository courtesy of @cole-h. Differences from upstream include:
    - We unrolled the original patch to git commits over the upstream sources to ease maintenance
    - Building big-endian versions of the binary in or [flake](https://github.com/onekey-sec/sasquatch/blob/sasquatch/flake.nix)
    - Added Darwin support
  
  #219169
- [x]  [`pyperscan`*](https://github.com/vlaci/pyperscan/): a [hyperscan](https://github.com/intel/hyperscan) binding for Python, which supports [vectorscan](https://github.com/VectorCamp/vectorscan): an alternative binding for aarch64 support
  https://github.com/NixOS/nixpkgs/pull/232314
- [x] [`vectorscan`](https://github.com/VectorCamp/vectorscan) : as a dependency for pyperscan
  https://github.com/NixOS/nixpkgs/pull/232314
- [x] [`arpy`](https://github.com/viraptor/arpy): an ar format parser Python library
    https://github.com/NixOS/nixpkgs/pull/217903
- [x] [`jefferson`*](https://github.com/onekey-sec/jefferson): a JFFS2 filesystem extraction tool written in Python
    https://github.com/NixOS/nixpkgs/pull/217843
- [x] [`cstruct`](https://github.com/andreax79/python-cstruct): a Python library to parse data using C style struct definitions. (Dependency of jefferson)
    https://github.com/NixOS/nixpkgs/pull/217843
- [x] [`ubi-reader`](https://github.com/jrspruitt/ubi_reader): a tool for reading UBI/UBIFS images written in Python
    https://github.com/NixOS/nixpkgs/pull/217917

I am a maintainer of packages marked by `*`,  but I am willing to package and submit PRs for all of the above dependencies as well. 

The one outstanding question is how to handle `sasquatch`.  Can we unify our efforts, or shall we have different forks?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217836
