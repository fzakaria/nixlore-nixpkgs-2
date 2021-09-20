From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wasmtime: 0.21.0 -> 0.32.1
Date: Mon, 20 Sep 2021 18:59:06 +0000
Message-ID: <109571.c923193842@nixpkgs.nixlore.dev>
In-Reply-To: <109571@nixpkgs.nixlore.dev>
References: <109571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109571#issuecomment-923193842
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumping straight to 0.30.0 (like we essentially have to anyway) successfully builds for me on linux, but the `checkPhase` fails building with the `rusty_v8` component trying to download a binary:
```
error: failed to run custom build command for `rusty_v8 v0.27.0`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/rusty_v8-c7fdf706d2e89b97/build-script-build` (exit status: 101)
  --- stdout
  cargo:rerun-if-changed=src/binding.cc
  download lockfile: "/build/source/target/x86_64-unknown-linux-gnu/release/build/lib_download.fslock"
  static lib URL: https://github.com/denoland/rusty_v8/releases/download/v0.27.0/librusty_v8_release_x86_64-unknown-linux-gnu.a
  cargo:rustc-link-search=/build/source/target/x86_64-unknown-linux-gnu/release/gn_out/obj
  Downloading https://github.com/denoland/rusty_v8/releases/download/v0.27.0/librusty_v8_release_x86_64-unknown-linux-gnu.a
  Downloading https://github.com/denoland/rusty_v8/releases/download/v0.27.0/librusty_v8_release_x86_64-unknown-linux-gnu.a...
  <urlopen error [Errno -2] Name or service not known>
  Retrying in 5 s ...
```
Looks like something `deno` has already had to deal with.

Edit: appears that `rusty_v8` is only needed for the fuzzing-related parts of the tests and I wouldn't imagine they're any use to us anyway: https://github.com/bytecodealliance/wasmtime/blob/51131a3accb66aa7d94446b1652c2e3d968e7180/crates/fuzzing/Cargo.toml#L30
