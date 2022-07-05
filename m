From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: builder for '/nix/store/pbwah23n5vhb64bpdb39hb3hpv6v325f-fprintd-tod-1.90.9.drv' failed with exit code 1
Date: Tue, 05 Jul 2022 15:28:29 +0000
Message-ID: <175212.c1175194129@nixpkgs.nixlore.dev>
In-Reply-To: <175212@nixpkgs.nixlore.dev>
References: <175212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175212#issuecomment-1175194129
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream refuses to fix this: https://gitlab.freedesktop.org/libfprint/libfprint/-/issues/484

The good news is that with the updated `libusb1` my previous attempt seems to work again on NixOS 22.05.

```nix
{
  services.fprintd = {
    enable = true;
    package = with pkgs; fprintd-tod.overrideAttrs ({ patches ? [], postPatch ? "", ... }: {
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
    tod = {
      enable = true;
      driver = pkgs.libfprint-2-tod1-goodix;
    };
  };
  systemd.services."fprintd".environment."G_MESSAGES_DEBUG" = "all"; # for good measure
```
