From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix pkgsMusl.cargo via cargoSetupHook
Date: Thu, 24 Nov 2022 23:40:54 +0000
Message-ID: <198311.c1326894295@nixpkgs.nixlore.dev>
In-Reply-To: <198311@nixpkgs.nixlore.dev>
References: <198311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198311#issuecomment-1326894295
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


This PR seems to have regressed packages being able to set `target.*.rustflags` inside a `.cargo/config` file. I'm investigating sapling being broken on darwin (see #201798), and that setting is not getting through to the compiler. Since the setup hook sets `host.rustflags`, it seems that any `.cargo/config` file inside projects will have its `target.aarch64-apple-darwin.rustflags` setting ignored. This is the resulting config:

```
[nix-shell:/tmp/sapling/source/eden/scm]$ RUSTC_BOOTSTRAP=1 cargo config -Z unstable-options get --show-origin
-snip-
source.vendored-sources.directory = "cargo-vendor-dir" # /private/tmp/sapling/.cargo/config
target.aarch64-apple-darwin.linker = "/nix/store/v069wkyb6y6qw2bhpzag5kka19j7clgg-clang-wrapper-11.1.0/
bin/cc" # /private/tmp/sapling/.cargo/config
target.aarch64-apple-darwin.rustflags = [
    "-C", # /private/tmp/sapling/source/eden/scm/.cargo/config
    "link-args=-Wl,-undefined,dynamic_lookup", # /private/tmp/sapling/source/eden/scm/.cargo/config
    "-C", # /private/tmp/sapling/.cargo/config
    "target-feature=-crt-static", # /private/tmp/sapling/.cargo/config
]
target.arm64-apple-darwin.rustflags = [
    "-C", # /private/tmp/sapling/source/eden/scm/.cargo/config
    "link-args=-Wl,-undefined,dynamic_lookup", # /private/tmp/sapling/source/eden/scm/.cargo/config
]
target.i686-apple-darwin.rustflags = [
    "-C", # /private/tmp/sapling/source/eden/scm/.cargo/config
    "link-args=-Wl,-undefined,dynamic_lookup", # /private/tmp/sapling/source/eden/scm/.cargo/config
]
target.x86_64-apple-darwin.rustflags = [
    "-C", # /private/tmp/sapling/source/eden/scm/.cargo/config
    "link-args=-Wl,-undefined,dynamic_lookup", # /private/tmp/sapling/source/eden/scm/.cargo/config
]
unstable.host-config = true # /private/tmp/sapling/.cargo/config
unstable.target-applies-to-host = true # /private/tmp/sapling/.cargo/config
```
