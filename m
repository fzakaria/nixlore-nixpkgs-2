From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst_all_1: fix build with X11, Wayland or GL disabled
Date: Fri, 11 Nov 2022 22:21:21 +0000
Message-ID: <191685.c1312235215@nixpkgs.nixlore.dev>
In-Reply-To: <191685@nixpkgs.nixlore.dev>
References: <191685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191685#issuecomment-1312235215
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  This is the script I used to test this PR
```
{ nixpkgs ? <nixpkgs> }: let
  gstOverlay = overlay: (import nixpkgs {
    overlays = [ (final: prev: {
      gst_all_1 = prev.gst_all_1
        // (overlay final.gst_all_1 prev.gst_all_1)
        // {
          # error: argument 2 of '__atomic_load' must not be a pointer to a 'volatile' type
          gstreamermm = null;
        };
    }) ];
  }).gst_all_1;
in {
  gst_all_1_x11_gl_wayland = gstOverlay (_: prev: {
    gst-plugins-base = prev.gst-plugins-base.override {
      enableX11 = true;
      enableGl = true;
      enableWayland = true;
    };
  });

  gst_all_1_x11_gl = gstOverlay (_: prev: {
    gst-plugins-base = prev.gst-plugins-base.override {
      enableX11 = true;
      enableGl = true;
      enableWayland = false;
    };
  });

  gst_all_1_x11_wayland = gstOverlay (_: prev: {
    gst-plugins-base = prev.gst-plugins-base.override {
      enableX11 = true;
      enableGl = false;
      enableWayland = true;
    };
  });

  gst_all_1_x11 = gstOverlay (_: prev: {
    gst-plugins-base = prev.gst-plugins-base.override {
      enableX11 = true;
      enableGl = false;
      enableWayland = false;
    };
  });

  gst_all_1_gl_wayland = gstOverlay (_: prev: {
    gst-plugins-base = prev.gst-plugins-base.override {
      enableX11 = false;
      enableGl = true;
      enableWayland = true;
    };
  });

  gst_all_1_wayland = gstOverlay (_: prev: {
    gst-plugins-base = prev.gst-plugins-base.override {
      enableX11 = false;
      enableGl = false;
      enableWayland = true;
    };
  });

  gst_all_1 = gstOverlay (_: prev: {
    gst-plugins-base = prev.gst-plugins-base.override {
      enableX11 = false;
      enableGl = false;
      enableWayland = false;
    };
  });
}
```
