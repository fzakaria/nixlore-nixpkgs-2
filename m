From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `sccache` marked as Linux-only
Date: Mon, 22 Mar 2021 14:44:38 +0000
Message-ID: <116251.c804118322@nixpkgs.nixlore.dev>
In-Reply-To: <116251@nixpkgs.nixlore.dev>
References: <116251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116251#issuecomment-804118322
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build currently fails on darwin:
```
error[E0432]: unresolved import `nix::mount`
 --> /private/tmp/nix-build-sccache-0.2.15.drv-0/sccache-0.2.15-vendor.tar.gz/libmount/src/bind.rs:6:10
  |
6 | use nix::mount::{MsFlags, mount};
  |          ^^^^^ could not find `mount` in `nix`

error[E0432]: unresolved import `nix::mount`
 --> /private/tmp/nix-build-sccache-0.2.15.drv-0/sccache-0.2.15-vendor.tar.gz/libmount/src/overlay.rs:8:10
  |
8 | use nix::mount::{MsFlags, mount};
  |          ^^^^^ could not find `mount` in `nix`

error[E0432]: unresolved import `nix::mount`
 --> /private/tmp/nix-build-sccache-0.2.15.drv-0/sccache-0.2.15-vendor.tar.gz/libmount/src/tmpfs.rs:8:10
  |
8 | use nix::mount::{MsFlags, mount};
  |          ^^^^^ could not find `mount` in `nix`

error[E0432]: unresolved import `nix::mount`
 --> /private/tmp/nix-build-sccache-0.2.15.drv-0/sccache-0.2.15-vendor.tar.gz/libmount/src/modify.rs:5:10
  |
5 | use nix::mount::{MsFlags, mount};
  |          ^^^^^ could not find `mount` in `nix`

error[E0432]: unresolved import `nix::mount`
  --> /private/tmp/nix-build-sccache-0.2.15.drv-0/sccache-0.2.15-vendor.tar.gz/libmount/src/remount.rs:10:10
   |
10 | use nix::mount::{MsFlags, mount};
   |          ^^^^^ could not find `mount` in `nix`

error[E0432]: unresolved import `nix::mount`
  --> /private/tmp/nix-build-sccache-0.2.15.drv-0/sccache-0.2.15-vendor.tar.gz/libmount/src/mountinfo.rs:10:10
   |
10 | use nix::mount::MsFlags;
   |          ^^^^^ could not find `mount` in `nix`

error: aborting due to 6 previous errors

For more information about this error, try `rustc --explain E0432`.
error: could not compile `libmount`

To learn more, run the command again with --verbose.
warning: build failed, waiting for other jobs to finish...
error: build failed
```
