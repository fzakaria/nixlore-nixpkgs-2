From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: Fix systemd-{cryptenroll,cryptsetup} TPM2 and FIDO2 support
Date: Mon, 01 Aug 2022 08:49:41 +0000
Message-ID: <179823.r1056955290@nixpkgs.nixlore.dev>
In-Reply-To: <179823@nixpkgs.nixlore.dev>
References: <179823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179823#pullrequestreview-1056955290
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I tried this with FIDO2, and the following changes are required:

1. Since #167167, files in `${cfg.package}/lib` are only selectively copied. This means `lib/systemd/.systemd-cryptsetup-wrapped` doesn't exist and `systemd-cryptsetup@.service` simply crashes with `255/EXCEPTION`.
1. The above problem also means that `lib/cryptsetup/libcryptsetup-token-systemd-{tpm2,fido2}.so` do not exist in initrd, causing immediate fallback to password.
1. A missing dependency means that FIDO2 support is not actually added into `systemdStage1`: #184510.
1. `libfido2` needs to be added to the initrd as well, otherwise the unlocking process will simply crash with `FIDO2 support is not installed`.

I don't have enough compute to actually rebuild the world, so I used the following config to replicate the PR:

```nix
{ pkgs, lib, ... }:
let
  cryptsetup' = pkgs.cryptsetup.overrideAttrs (old: {
    patches = (old.patches or []) ++ [
      ./relative-token-path.patch
    ];
  });

  # https://github.com/NixOS/nixpkgs/pull/184510
  libfido2' = pkgs.libfido2.overrideAttrs (old: {
    propagatedBuildInputs = (old.propagatedBuildInputs or []) ++ [
      pkgs.openssl
    ];
  });

  patchSystemd = systemd: (systemd.override {
    cryptsetup = cryptsetup';
    libfido2 = libfido2';
  }).overrideAttrs (old: {
    nativeBuildInputs = (old.nativeBuildInputs or []) ++ [
      pkgs.makeBinaryWrapper
    ];

    postFixup = (old.postFixup or "") + ''
      for f in lib/systemd/systemd-cryptsetup bin/systemd-cryptenroll; do
        # This needs to be in LD_LIBRARY_PATH because rpath on a binary is not propagated to libraries using dlopen, in this case `libcryptsetup.so`
        wrapProgram $out/$f --prefix LD_LIBRARY_PATH : ${placeholder "out"}/lib/cryptsetup
      done
    '';
  });

  systemdStage1' = patchSystemd pkgs.systemdStage1;
in {
  boot.initrd.systemd = {
    enable = true;
    package = systemdStage1';
    emergencyAccess = true;
    initrdBin = with pkgs; [ gnugrep cryptsetup strace ]; # for debugging only

    storePaths = [
      # FIXME: Add to PR in a clean way
      "${systemdStage1'}/lib/systemd/.systemd-cryptsetup-wrapped"
      "${systemdStage1'}/lib/cryptsetup/libcryptsetup-token-systemd-tpm2.so"
      "${systemdStage1'}/lib/cryptsetup/libcryptsetup-token-systemd-fido2.so"
      libfido2'
    ];
  };
}
```

FIDO2 unlocking works with the above changes, and I haven't tested TPM2.
