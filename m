From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchipfs: support api/v0/get
Date: Wed, 08 Sep 2021 19:32:37 +0000
Message-ID: <136688.c915513004@nixpkgs.nixlore.dev>
In-Reply-To: <136688@nixpkgs.nixlore.dev>
References: <136688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136688#issuecomment-915513004
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a small test script
```bash
#!/usr/bin/env bash

# test nixos fetchipfs
# requires ../fetchipfs from
# https://github.com/NixOS/nixpkgs/tree/0d35cc9d2b393f5e700f508ed859a2406884311b/pkgs/build-support/fetchipfs

# TODO use ipfs http api to add tarchive files
# https://docs.ipfs.io/reference/http/api/#api-v0-tar-add

set -e # exit on first error
set -o xtrace # print all commands

pidof ipfs || { echo start ipfs daemon; ipfs daemon & sleep 5; }

test() {
  local path="$1"
  out="$(ipfs add --recursive "$path" 2>/dev/null)"
  ipfs_hash=$(echo "$out" | tail -n1 | cut -d' ' -f2)
  sha256recursive=$(nix-hash --type sha256 "$path" | cut -d' ' -f1)

  cat >fetchipfs-test.nix <<EOF
{ curl, stdenv }:
let fetchipfs = import ../fetchipfs { inherit curl stdenv; }; in
fetchipfs { ipfs = "${ipfs_hash}"; sha256 = "${sha256recursive}"; }
EOF
  nix-build -E 'with import <nixpkgs> { }; callPackage ./fetchipfs-test.nix { }'
}

dd if=/dev/urandom bs=1024 count=1 status=none | base64 >random.txt
test random.txt
rm random.txt

mkdir random || true # allow to fail
dd if=/dev/urandom bs=1024 count=1 status=none | base64 >random/a.txt
dd if=/dev/urandom bs=1024 count=1 status=none | base64 >random/b.txt
test random
rm -rf random

echo pass
```
