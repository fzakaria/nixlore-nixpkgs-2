From: "armijnhemel" <armijnhemel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zcat from gzip and ncompress conflict
Date: Mon, 11 Oct 2021 16:38:04 +0000
Message-ID: <141270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141270
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The `gzip` and `ncompress` packages both provide an implementation of `zcat` that is incompatible. This is leading to some trouble when having both packages installed and executing shell scripts that expect `zcat` to be present in the path.

Since `ncompress` isn't that widely used I would recommend to either remove `zcat` from `ncompress` (it is a symbolic link anyway) or to rename it to `zcat-ncompress`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install `ncompress` and `gzip`
2. run `zcat` on a gzip compressed file (example: some `tar.gz`)

### Additional context
There might be valid use cases where `zcat` from `ncompress` is used, for example for very old shell scripts dating back to the early 1990s or earlier. These days the default `zcat` is expected to be from `gzip` and other distributions (like Fedora) do not seem to be creating the `zcat` symlink for `ncompress`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141270
