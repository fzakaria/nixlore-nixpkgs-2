From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage does not apply patches
Date: Sat, 03 Sep 2022 04:05:46 +0000
Message-ID: <189533.c1236043454@nixpkgs.nixlore.dev>
In-Reply-To: <189533@nixpkgs.nixlore.dev>
References: <189533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189533#issuecomment-1236043454
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. `radicle-cli` is [already packaged](https://github.com/NixOS/nixpkgs/blob/104d14b3c1b9a9b20d2c864028b742889753b247/pkgs/applications/version-management/git-and-tools/radicle-cli/default.nix)
2. `patches` works fine with `buildRustPackage`, the issue is that there are two tests named `can_be_initialized`, and you're only patching one out ([here](https://github.com/radicle-dev/radicle-cli/blob/1e6ed9b84784a4aa58dd30a9f8458710738f1bab/tests/cli.rs#L20) is the other)
