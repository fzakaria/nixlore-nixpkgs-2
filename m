From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get `adb` and `fastboot` builds from source (via robotnix)
Date: Tue, 03 Nov 2020 18:26:51 +0000
Message-ID: <101425.c721301229@nixpkgs.nixlore.dev>
In-Reply-To: <101425@nixpkgs.nixlore.dev>
References: <101425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101425#issuecomment-721301229
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll summarize some of the discussion in other issues (#75603 and https://github.com/danielfullmer/robotnix/issues/25), as well as the relevant [slides](https://cfp.nixcon.org/media/robotnix-nixcon2020-final.pdf) from my talk at Nixcon 2020.
I currently have two working ways to build `adb` / `fastboot` from source:

## Use the existing android build system (`ckati` + `soong`).
Try this using by building `sdk/adb.nix` from https://github.com/danielfullmer/robotnix
  - Pros:
    - maintainability (at least, when compared with option 2)
  - Cons:
    - Uses Google's prebuilt toolchains.  I believe these toolchains only support `aarch64` via cross-compilation from `x86_64`.
    - Likely requires checking out all (or nearly all) of the AOSP source tree (>40GB of source) to build. See #75603 for additional discussion
  - Difficulty: 4/10.  This really just requires extracting a more minimal build script from `robotnix` (and potentially refactoring the updater script).

## Use my experimental projects to convert the android build system to a nix-native build system: [blueprint2nix](https://github.com/danielfullmer/blueprint2nix) + [soongnix](https://github.com/danielfullmer/soongnix).
Try this by building the `fastboot` or `adb` attribute from the `default.nix` of https://github.com/danielfullmer/soongnix
  - Pros:
    - Uses nixpkgs toolchains. Supports native compilation on `aarch64-linux`. (Tested working on my pinebook pro)
    - Only requires checking out the subset of source that is actually needed to build the projects.
  - Cons:
    - Maintainability.  Each new android release may require serious updates for `blueprint2nix` and `soongnix`.
  - Difficulty: 7/10.  blueprint2nix / soongnix would need to updated to work with the latest `platform-tools` git tag from Google.  These projects also currently have nearly no documentation or comments throughout the source code. The code could likely use some serious refactoring as well.  Some (seemingly optional) modules used by `adb` or `fastboot` are currently unimplemented in `soongnix` (e.g. `java_binary_host` for `fastdeploy`)

I'm not exactly sure if/when I'll have time to work on this myself in the near future.  But, I'm available to help answer any questions if anyone else is interested in working on this..
