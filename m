From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-bad: libva is Linux-only
Date: Wed, 18 Nov 2020 02:48:54 +0000
Message-ID: <104098.c729341701@nixpkgs.nixlore.dev>
In-Reply-To: <104098@nixpkgs.nixlore.dev>
References: <104098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104098#issuecomment-729341701
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 104098` [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- gst_all_1.gst-plugins-bad
```
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /Users/lukegb/.cache/nixpkgs-review/pr-104098-1/build.nix
builder for '/nix/store/fx227z5wb9g15xz15d6gb5mp3n3va2ga-gst-plugins-bad-1.18.0.drv' failed with exit code 1; last 10 log lines:
  Library lumin_rt_app_1_5 skipped: feature magicleap disabled
  Has header "sys/socket.h" : YES (cached)
  Dependency gudev-1.0 skipped: feature uvch264 disabled
  Dependency libusb-1.0 skipped: feature uvch264 disabled
  Has header "linux/uvcvideo.h" : NO 
  Run-time dependency gudev-1.0 found: NO (tried pkgconfig and framework)
  
  sys/v4l2codecs/meson.build:12:0: ERROR: Dependency "gudev-1.0" not found, tried pkgconfig and framework
  
  A full log can be found at /private/tmp/nix-build-gst-plugins-bad-1.18.0.drv-0/gst-plugins-bad-1.18.0/build/meson-logs/meson-log.txt
cannot build derivation '/nix/store/p19kifpb0dm9i6bwql08k1vnjpxhdlnf-env.drv': 1 dependencies couldn't be built
```
