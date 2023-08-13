From: "ADKaster" <ADKaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladybird: unstable-2023-01-17 -> unstable-2024-03-16
Date: Sun, 13 Aug 2023 22:20:04 +0000
Message-ID: <248456.c1676478406@nixpkgs.nixlore.dev>
In-Reply-To: <248456@nixpkgs.nixlore.dev>
References: <248456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248456#issuecomment-1676478406
X-GitHub-Login: ADKaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps try using darwin.apple_sdk_11_0.callPackage instead of callPackage (last bullet at https://nixos.org/manual/nixpkgs/stable/index.html#sec-darwin )

all-packages.nix currently has this:
```
 ladybird = qt6Packages.callPackage ../applications/networking/browsers/ladybird {
    stdenv = if stdenv.isDarwin then darwin.apple_sdk_11_0.llvmPackages_14.stdenv else stdenv;
  };
```

I did a check of `env | grep PATH` with the current setup, and saw that `clang-wrapper-11` was *before* `clang-wrapper-14` in the path on my machine.

Which seems... guaranteed not to work?
```
PATH=/nix/store/32w82ry9cb7bsxdx324wjnbdgh989dqk-cmake-3.26.4/bin
/nix/store/69dxkkb3vwx73n332fldjvll393cpydp-ps-adv_cmds-119/bin
/nix/store/jcd8f778j0ckdmp50h9wn8iakkclf2cd-ninja-1.11.1/bin
/nix/store/7dkbcs6vgwbkb6rafh03j9j0bn8qpki0-clang-wrapper-11.1.0/bin
/nix/store/78g551gc2wkzr06ar571fgvj6qn5gi14-clang-11.1.0/bin
/nix/store/r30ljn3w4317s0xhf8s6wf3c3kx5cfiv-coreutils-9.3/bin
/nix/store/dnvdnqc5cdx499j2y0pyqlsdvd868y08-cctools-binutils-darwin-wrapper-11.1.0-973.0.1/bin
/nix/store/6j9rsw4086h5g8db7anxy6bbrsv4zqz7-cctools-binutils-darwin-11.1.0-973.0.1/bin
/nix/store/3h3nfz7qbf8f9j2acvsdaqs59dd0pkkp-lndir-1.0.4/bin
/nix/store/fgap77lk5a7q9xjan91cf135bvymvb4m-clang-wrapper-14.0.6/bin
/nix/store/n8zdf0a7zz7jk4md936j97g5gykhl5sc-clang-14.0.6/bin
```

If I change it to this (with the required `with qt6Packages;` additions to nativeBuildInputs and buildInputs):

```
  ladybird = darwin.apple_sdk_11_0.callPackage ../applications/networking/browsers/ladybird {
    stdenv = if stdenv.isDarwin then darwin.apple_sdk_11_0.llvmPackages_16.stdenv else stdenv;
  };
```

Then I see the same, but with clang-wrapper-16 at the position that clang-wrapper-14 was at:
```
PATH=/nix/store/32w82ry9cb7bsxdx324wjnbdgh989dqk-cmake-3.26.4/bin
/nix/store/69dxkkb3vwx73n332fldjvll393cpydp-ps-adv_cmds-119/bin
/nix/store/jcd8f778j0ckdmp50h9wn8iakkclf2cd-ninja-1.11.1/bin
/nix/store/7dkbcs6vgwbkb6rafh03j9j0bn8qpki0-clang-wrapper-11.1.0/bin
/nix/store/78g551gc2wkzr06ar571fgvj6qn5gi14-clang-11.1.0/bin
/nix/store/r30ljn3w4317s0xhf8s6wf3c3kx5cfiv-coreutils-9.3/bin
/nix/store/dnvdnqc5cdx499j2y0pyqlsdvd868y08-cctools-binutils-darwin-wrapper-11.1.0-973.0.1/bin
/nix/store/6j9rsw4086h5g8db7anxy6bbrsv4zqz7-cctools-binutils-darwin-11.1.0-973.0.1/bin
/nix/store/3h3nfz7qbf8f9j2acvsdaqs59dd0pkkp-lndir-1.0.4/bin
/nix/store/3dl7pdy82jdzbxixgbvvdl89hq5mh8dz-clang-wrapper-16.0.6/bin
/nix/store/c52xq08a10zqkazj4q0a3y4md672505g-clang-16.0.6/bin
```
Is this supposed to work?
