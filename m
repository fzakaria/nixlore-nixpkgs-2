From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: build cargoDeps with `pname`
Date: Fri, 12 Feb 2021 12:29:49 +0000
Message-ID: <112764.c778167752@nixpkgs.nixlore.dev>
In-Reply-To: <112764@nixpkgs.nixlore.dev>
References: <112764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112764#issuecomment-778167752
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@limeytexan: thanks for the treewide update :+1: , though it currently misses cases where SRI hashes are used. E.g.:

```
❯ nix-build -A broot
[...]
error: --- Error --- nix-daemon
hash mismatch in fixed-output derivation '/nix/store/mv8qlbfw3823rb7x04bv7kjxbpba8p40-broot-vendor.tar.gz.drv':
  specified: sha256-ffFS1myFjoQ6768D4zUytN6F9paWeJJFPFugCrfh4iU=
     got:    sha256-JmBZcDVYJaK1cK05cxx5BrnGWp4t8ca6FLUbvIot67s=
error: --- Error ---------------------------------------------------------------------------------------------------------------- nix-build
path '/nix/store/vdrf94baf9lwydmb7h5a5zs3prpngm1b-broot-vendor.tar.gz' is not valid
```

Seems like the only difference is that it needs `(wanted|specified)` as the pattern in place of `wanted`.
