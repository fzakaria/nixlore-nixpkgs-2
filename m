From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solana: testnet cli init at 1.9.2
Date: Thu, 06 Jan 2022 11:33:08 +0000
Message-ID: <152055.rc779484722@nixpkgs.nixlore.dev>
In-Reply-To: <152055.patch.18ae40ecd1ec@nixpkgs.nixlore.dev>
References: <152055@nixpkgs.nixlore.dev> <152055.patch.18ae40ecd1ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152055#discussion_r779484722
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/solana/default.nix b/pkgs/applications/blockchains/solana/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +, lib
> +, rustPlatform
> +, IOKit
> +, Security
> +, AppKit
> +, openssl
> +, pkg-config
> +, rustfmt

It needs `udev`, `zlib`, and also `rocksdb` for the validator, although for just the `solana` CLI, `rocksdb` may not be needed. Currently this does not build on Linux:

```
builder for '/nix/store/6bpwzj3k3864vcv3x9q559f0gzqas9q9-solana-testnet-cli-1.9.2.drv' failed with exit code 101; last 10 log lines:
    thread 'main' panicked at 'Unable to find libudev: `"pkg-config" "--libs" "--cflags" "libudev"` did not exit successfully: exit status: 1
    --- stderr
    Package libudev was not found in the pkg-config search path.
    Perhaps you should add the directory containing `libudev.pc'
    to the PKG_CONFIG_PATH environment variable
    No package 'libudev' found
    ', /build/solana-testnet-cli-1.9.2-vendor.tar.gz/hidapi/build.rs:55:54
    note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
  warning: build failed, waiting for other jobs to finish...
  error: build failed
```
