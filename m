From: "pandaman64" <pandaman64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-rust-crate: disable incremental builds
Date: Sat, 10 Jul 2021 12:28:33 +0000
Message-ID: <129763.c877630184@nixpkgs.nixlore.dev>
In-Reply-To: <129763@nixpkgs.nixlore.dev>
References: <129763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129763#issuecomment-877630184
X-GitHub-Login: pandaman64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirmed that this patch does suppress incremental builds:

build log **without** this patch:
```
~$ cd /tmp

# compile a Rust crate using buildRustCrate without this patch
/tmp$ nix-shell ~/nixpkgs/default.nix -A cargo-download

# RUSTC_FORCE_INCREMENTAL=1 is needed for allowing rustc to do incremental builds
[nix-shell:/tmp]$ RUSTC_FORCE_INCREMENTAL=1 genericBuild
# this build log contains rustc invocation with `-C incremental=no`
<...build log...>

[nix-shell:/tmp/cargo-download-0.1.2.tar.gz]$ ls
# build result contains `no` directory
Cargo.toml  Cargo.toml.orig  LICENSE  README.md  no  src  target

[nix-shell:/tmp/cargo-download-0.1.2.tar.gz]$ ls no/
# with incremental builds information
cargo_download-cvuma7mz0ncd
```
build log **with** this patch:
```
# with this patch
~$ cd /tmp
[nix-shell:/tmp]$ sudo rm -r cargo-download-0.1.2.tar.gz

# we also allow incremental builds here
[nix-shell:/tmp]$ RUSTC_FORCE_INCREMENTAL=1 genericBuild
# but rustc invocation does not contain `-C incremental` this time
<build log>

[nix-shell:/tmp/cargo-download-0.1.2.tar.gz]$ ls
# therefore, no incremental builds directory here
Cargo.toml  Cargo.toml.orig  LICENSE  README.md  src  target
```
