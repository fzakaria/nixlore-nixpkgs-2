From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmk: 0.0.45 -> 0.0.52
Date: Thu, 24 Jun 2021 09:25:32 +0000
Message-ID: <127863.c867485047@nixpkgs.nixlore.dev>
In-Reply-To: <127863@nixpkgs.nixlore.dev>
References: <127863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127863#issuecomment-867485047
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can think of two ways to solve this problem.

1. Packaging `qmk_firmware` and including `qmk` as a dependency for it. `qmk_firmware` should compile all of the firmwares by default, but it also should have an overridable attribute set. Keyboard files will be copied into the `nix store` and built alongside firmware files. Custom keyboard users will preferably use an overlay to build a crafted firmware and then get the `hex` file from  `nix store` to flash it. `qmk flash` is still unusable with this approach.

```
packageOverrides = super: let self = super.pkgs; in {
  myQMK = pkgs.qmk_firmware.override { 
    customLayout = true;
    customSrc = fetchFromGitHub { ... };
    customDst = "keyboads/ergodox_ez/keymaps/bb2020";
    customPreBuild = "qmk json2c layout.json >keymap.c";
    
    makeFlags = "qmk compile -kb ergodox_ez -km bb2020";
  }
}
```

2. Another solution would be pushing QMK's `shell.nix` into `nixpkgs` and making it work without triggering any compilation (especially `gcc`). This approach would be similar to [androidenv](https://github.com/NixOS/nixpkgs/tree/nixos-unstable/pkgs/development/mobile/androidenv/examples/shell.nix). This is also problematic because there will be inconsistency between `qmk_firmware` fork and build tools. It is because every time the fork is pulled from upstream, one should call `qmk setup` to update the build environment.
