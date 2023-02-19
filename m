From: "nirs" <nirs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blkhash: init at 0.7.1
Date: Sun, 19 Feb 2023 22:11:56 +0000
Message-ID: <215551.c1436111185@nixpkgs.nixlore.dev>
In-Reply-To: <215551@nixpkgs.nixlore.dev>
References: <215551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215551#issuecomment-1436111185
X-GitHub-Login: nirs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@noisersup: One issue - current build installs unity headers and pkgconfig files:

```
Installing subprojects/unity/libunity.a to /nix/store/8sr9agjz7zdkp555gjds580zblmf3588-blkhash-0.7.1/lib
Installing /private/tmp/nix-build-blkhash-0.7.1.drv-0/source/subprojects/unity/src/unity.h to /nix/store/8sr9agjz7zdkp555gjds580zblmf3588-blkhash-0.7.1/include/unity/
Installing /private/tmp/nix-build-blkhash-0.7.1.drv-0/source/subprojects/unity/src/unity_internals.h to /nix/store/8sr9agjz7zdkp555gjds580zblmf3588-blkhash-0.7.1/include/unity/
Installing /private/tmp/nix-build-blkhash-0.7.1.drv-0/source/build/meson-private/unity.pc to /nix/store/8sr9agjz7zdkp555gjds580zblmf3588-blkhash-0.7.1/lib/pkgconfig
```
This is wrong, since unity is a test dependency and it should not be installed
on the target.

This is an issue with latest meson, fixed upstream like this:
https://gitlab.com/nirs/blkhash/-/commit/ff1046664a0617e1f23705123f66b701a4da2c5f

If there is a way to set arguments for the meson install command, you need to add
`--skip-subprojects` to avoid this.
