From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Sat, 13 Dec 2025 01:10:18 +0000
Message-ID: <225743.c3648678225@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-3648678225
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Reporting success* on Dell Precision 5690 (nixos unstable + patches)

* with many many local rebuilds

With the inimitable [Hans de Goede](https://github.com/jwrdegoede)'s latest upstream patches in Linux 6.18 and libcamera, my IPU6 ov02e10 camera is finally working in NixOS. And yes, this includes the final boss of IPU6 support: the in-browser Zoom client.

## To reproduce:

First, note that the IPU6 driver in 6.18.0 currently crashes due to a kernel regression, fixed by https://github.com/torvalds/linux/commit/31b931bebd11a0f00967114f62c8c38952f483e5. This fix will hopefully be included in a later patch release, but for now, we have to patch the kernel:
```nix
boot.kernelPackages = pkgs.linuxPackages_6_18;
boot.kernelPatches = [
  {
    name = "dma-mapping-fix-dma_bit_mask";
    patch = pkgs.fetchpatch {
      url = "https://github.com/torvalds/linux/commit/31b931bebd11a0f00967114f62c8c38952f483e5.patch";
      hash = "sha256-SRVozzu1wc79wG3T0kEVuL3vcWMjN5QDN+llqwjxGlg=";
    };
  }
];
```
In addition, we need libcamera 0.6.0 for Hans's fixes to ipa_soft_simple. I am currently gunning to get this into staging ASAP, but for now I'm using an overlay. (This is the real painful part of the rebuild - libcamera is a very low level dependency. This overlay required about 350 rebuilds on my system, including qtwebengine, chromium, pipewire, etc.)
```nix
nixpkgs.overlays = [
  (final: prev: {
    libcamera = prev.libcamera.overrideAttrs (oa: rec {
      version = "0.6.0";
      src = pkgs.fetchgit {
        url = "https://git.libcamera.org/libcamera/libcamera.git";
        rev = "v${version}";
        hash = "sha256-zGcbzL1Q2hUaj/s9NjBlp7hVjmSFb0GF8CnCoDS82Tw=";
      };
      buildInputs = oa.buildInputs ++ [
        final.libunwind
      ];
    });
  })
];
```
I have not tested V4L support yet, but the camera is working in Chromium and Firefox webapps (with `media.webrtc.camera.allow-pipewire` enabled for the latter). This includes Google Meet and Zoom, in addition to less problematic native apps such as qcam and cheese.

If you have another webcam app you'd like to test but can't stomach the rebuild cost, please let me know and I'll check if it's at least working on my setup.
