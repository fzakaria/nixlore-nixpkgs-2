From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: builder for '/nix/store/pbwah23n5vhb64bpdb39hb3hpv6v325f-fprintd-tod-1.90.9.drv' failed with exit code 1
Date: Tue, 07 Jun 2022 19:35:30 +0000
Message-ID: <175212.c1149084235@nixpkgs.nixlore.dev>
In-Reply-To: <175212@nixpkgs.nixlore.dev>
References: <175212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175212#issuecomment-1149084235
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This finally builds and doesn't segfault but still doesn't work.

```nix
{
  services.fprintd.package = with pkgs;
    (fprintd-tod.override {
      libfprint-tod = libfprint-tod.override {
        libfprint = libfprint.override {
          gusb = gusb.override {
            libusb1 = libusb1.overrideAttrs ({ patches ? [], ... }: {
              patches = patches ++ [
                (fetchpatch {
                  name = "core-Unset-device-ctx-if-it-has-been-destroyed";
                  url = "https://github.com/libusb/libusb/commit/c3639bc23eaaed7fa94d377af42f00ddc5083de2.patch";
                  sha256 = "sha256-gBtV5b3U+bM44KFykrXA34EdI8XxgoHXdK+UbjBjAAo=";
                })
                (fetchpatch {
                  name = "io-Track-device-in-usbi-transfer";
                  url = "https://github.com/libusb/libusb/commit/7cc06ea5c7c3b36801421a6be17b51b92c1bc05a.patch";
                  sha256 = "sha256-sI+5bk50ZZuchMYnlI5K7qFT+rGdgM6f3N0vfUTYxvE=";
                })
              ];
            });
          };
        };
      };
    }).overrideAttrs ({ patches ? [], postPatch ? "", ... }: {
      patches = patches ++ [
        (fetchpatch {
          name = "use-more-idiomatic-correct-embedded-shell-scripting";
          url = "https://gitlab.freedesktop.org/libfprint/fprintd/-/commit/f4256533d1ffdc203c3f8c6ee42e8dcde470a93f.patch";
          sha256 = "sha256-4uPrYEgJyXU4zx2V3gwKKLaD6ty0wylSriHlvKvOhek=";
        })
        (fetchpatch {
          name = "remove-pointless-copying-of-files-into-build-directory";
          url = "https://gitlab.freedesktop.org/libfprint/fprintd/-/commit/2c34cef5ef2004d8479475db5523c572eb409a6b.patch";
          sha256 = "sha256-2pZBbMF1xjoDKn/jCAIldbeR2JNEVduXB8bqUrj2Ih4=";
        })
        (fetchpatch {
          name = "build-Do-not-use-positional-arguments-in-i18n.merge_file";
          url = "https://gitlab.freedesktop.org/libfprint/fprintd/-/commit/50943b1bd4f18d103c35233f0446ce7a31d1817e.patch";
          sha256 = "sha256-ANkAq6fr0VRjkS0ckvf/ddVB2mH4b2uJRTI4H8vPPes=";
        })
      ];
      postPatch = ''
        ${postPatch}
        # part of "remove-pointless-copying-of-files-into-build-directory" but git-apply doesn't handle renaming
        mv src/device.xml src/net.reactivated.Fprint.Device.xml
        mv src/manager.xml src/net.reactivated.Fprint.Manager.xml
      '';
    });
}
```

There is a mysterious `libgxfp_start_session failed` in the log, which Google knows [absolutely nothing about](https://www.google.com/search?q=libgxfp_start_session+failed).

```
Jun 07 20:58:16 laptop systemd[1]: Starting Fingerprint Authentication Daemon...
Jun 07 20:58:16 laptop fprintd[3094]: About to load configuration file '/nix/store/hbhkpn8rr3lghpq02l69nh6pfflalk94-fprintd-tod-1.90.9/etc/fprintd.conf'
Jun 07 20:58:16 laptop fprintd[3094]: Launching FprintObject
Jun 07 20:58:16 laptop fprintd[3094]: Opening driver /nix/store/qmbh0q4a089ayiidll1icj0g7gn3wmp2-libfprint-2-tod1-goodix-0.0.6/lib/libfprint-2/tod-1/libfprint-tod-goodix-53xc-0.0.6.so
Jun 07 20:58:16 laptop fprintd[3094]: Found TOD entry point symbol 0x7fab9fe63920, GType is 10857360
Jun 07 20:58:16 laptop fprintd[3094]: Loading driver goodix-tod (Goodix Fingerprint Sensor 53xc)
Jun 07 20:58:16 laptop fprintd[3094]: No driver found for USB device 1D6B:0003
Jun 07 20:58:16 laptop fprintd[3094]: No driver found for USB device 1050:0407
Jun 07 20:58:16 laptop fprintd[3094]: No driver found for USB device 0C45:6A0F
Jun 07 20:58:16 laptop fprintd[3094]: Goodix libfpfint-tod driver version 0.0.6
Jun 07 20:58:17 laptop fprintd[3094]: Device reported probe completion
Jun 07 20:58:17 laptop fprintd[3094]: No driver found for USB device 8087:0026
Jun 07 20:58:17 laptop fprintd[3094]: No driver found for USB device 1D6B:0002
Jun 07 20:58:17 laptop fprintd[3094]: No driver found for USB device 1D6B:0003
Jun 07 20:58:17 laptop fprintd[3094]: No driver found for USB device 1D6B:0002
Jun 07 20:58:17 laptop fprintd[3094]: Completing action FPI_DEVICE_ACTION_PROBE in idle!
Jun 07 20:58:17 laptop fprintd[3094]: entering main loop
Jun 07 20:58:17 laptop systemd[1]: Started Fingerprint Authentication Daemon.
Jun 07 20:58:17 laptop fprintd[3094]: D-Bus service launched with name: net.reactivated.Fprint
Jun 07 20:58:20 laptop fprintd[3094]: Requesting device 'Goodix Fingerprint Sensor 53xc' authorization for method ListEnrolledFingers from :1.52
Jun 07 20:58:20 laptop fprintd[3094]: Getting authorization to perform Polkit action net.reactivated.fprint.device.setusername
Jun 07 20:58:20 laptop fprintd[3094]: Getting authorization to perform Polkit action net.reactivated.fprint.device.verify
Jun 07 20:58:20 laptop fprintd[3094]: Authorization granted to Goodix Fingerprint Sensor 53xc to call method 'ListEnrolledFingers' for device :1.52!
Jun 07 20:58:20 laptop fprintd[3094]: file_storage_discover_prints() for user 'henri' in '/var/lib/fprint/henri/goodix-tod/0'
Jun 07 20:58:20 laptop fprintd[3094]: Requesting device 'Goodix Fingerprint Sensor 53xc' authorization for method Claim from :1.52
Jun 07 20:58:20 laptop fprintd[3094]: Getting authorization to perform Polkit action net.reactivated.fprint.device.setusername
Jun 07 20:58:20 laptop fprintd[3094]: Getting authorization to perform Polkit action net.reactivated.fprint.device.verify
Jun 07 20:58:20 laptop fprintd[3094]: Authorization granted to Goodix Fingerprint Sensor 53xc to call method 'Claim' for device :1.52!
Jun 07 20:58:20 laptop fprintd[3094]: user 'henri' claiming the device: 0
Jun 07 20:58:20 laptop fprintd[3094]: 19088285: ../fprint-tod-goodix.c:536
Jun 07 20:58:20 laptop fprintd[3094]: libgxfp_start_session failed
Jun 07 20:58:20 laptop fprintd[3094]: Device reported open completion
Jun 07 20:58:20 laptop fprintd[3094]: Completing action FPI_DEVICE_ACTION_OPEN in idle!
Jun 07 20:58:33 laptop fprintd[3094]: Requesting device 'Goodix Fingerprint Sensor 53xc' authorization for method ListEnrolledFingers from :1.55
Jun 07 20:58:33 laptop fprintd[3094]: Getting authorization to perform Polkit action net.reactivated.fprint.device.setusername
Jun 07 20:58:33 laptop fprintd[3094]: Getting authorization to perform Polkit action net.reactivated.fprint.device.verify
Jun 07 20:58:33 laptop fprintd[3094]: Authorization granted to Goodix Fingerprint Sensor 53xc to call method 'ListEnrolledFingers' for device :1.55!
Jun 07 20:58:33 laptop fprintd[3094]: file_storage_discover_prints() for user 'henri' in '/var/lib/fprint/henri/goodix-tod/0'
Jun 07 20:58:33 laptop fprintd[3094]: Requesting device 'Goodix Fingerprint Sensor 53xc' authorization for method Claim from :1.55
Jun 07 20:58:33 laptop fprintd[3094]: Getting authorization to perform Polkit action net.reactivated.fprint.device.setusername
Jun 07 20:58:33 laptop fprintd[3094]: Getting authorization to perform Polkit action net.reactivated.fprint.device.verify
Jun 07 20:58:33 laptop fprintd[3094]: Authorization granted to Goodix Fingerprint Sensor 53xc to call method 'Claim' for device :1.55!
Jun 07 20:58:33 laptop fprintd[3094]: user 'henri' claiming the device: 0
Jun 07 20:59:03 laptop systemd[1]: fprintd.service: Deactivated successfully.
Jun 07 20:59:03 laptop systemd[1]: fprintd.service: Consumed 1.575s CPU time, no IP traffic.
```
