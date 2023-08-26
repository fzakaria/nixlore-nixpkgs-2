From: "cillynder" <cillynder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux kernel cannot be linked with the wrapped lld
Date: Sat, 26 Aug 2023 09:02:35 +0000
Message-ID: <242244.c1694235345@nixpkgs.nixlore.dev>
In-Reply-To: <242244@nixpkgs.nixlore.dev>
References: <242244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242244#issuecomment-1694235345
X-GitHub-Login: cillynder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that the wrapper [sets the dynamic linker](https://github.com/NixOS/nixpkgs/blob/8cc533303353553bd869007b0bbb20b4ce790692/pkgs/build-support/bintools-wrapper/ld-wrapper.sh#L89) and causes the linking to fail.
A workaround I [found](https://github.com/NixOS/nixpkgs/blob/8cc533303353553bd869007b0bbb20b4ce790692/pkgs/build-support/bintools-wrapper/default.nix#L75) is to set `sharedLibraryLoader` to null in bintools like so:
```nix
stdenv = overrideCC llvmPackages.stdenv (llvmPackages.stdenv.cc.override {
  bintools = llvmPackages.bintools.override {
    sharedLibraryLoader = null;
  };
});
```
I'm not sure what the implications of this are, if any, but my kernel seems to boot and work fine :D
