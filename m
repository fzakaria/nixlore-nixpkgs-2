From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst_all_1.gst-plugins-bad: adds voaacenc support
Date: Fri, 26 Feb 2021 18:48:02 +0000
Message-ID: <113822.c786828166@nixpkgs.nixlore.dev>
In-Reply-To: <113822@nixpkgs.nixlore.dev>
References: <113822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113822#issuecomment-786828166
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing ``gobject-introspection`` caused a regression:
```
Run-time dependency orc-0.4 found: YES 0.4.32
Program orcc found: YES (/nix/store/h666gplxlbp6bx926cwr7cm7vmay37xc-orc-0.4.32-dev/bin/orcc)
Header <gst/gstconfig.h> has symbol "GST_DISABLE_GST_DEBUG" with dependency gstreamer-1.0: NO
Message: GStreamer debug system is enabled
Program python3 found: YES (/nix/store/yl69v76azrz4daiqksrhb8nnmdiqdjg9-python3-3.8.8/bin/python3.8)
Program g-ir-scanner found: YES (/nix/store/9348f0896syjsfsx76kf4vpxgxp003m9-gobject-introspection-1.66.1-dev/bin/g-ir-scanner)
Using 'PKG_CONFIG' from environment with value: 'pkg-config'
Found pkg-config: /nix/store/1m90ppkamm4wk81l7ig65ircwiw7wiaa-pkg-config-wrapper-0.29.2/bin/pkg-config (0.29.2)
Did not find CMake 'cmake'
Found CMake: NO
Build-time dependency gobject-introspection-1.0 found: NO (tried pkgconfig)
gst-libs/gst/audio/meson.build:22:2: ERROR: Dependency "gobject-introspection-1.0" not found, tried pkgconfig
A full log can be found at /build/gst-plugins-bad-1.18.2/build/meson-logs/meson-log.txt
builder for '/nix/store/1rlgmirl51ayivby585f69rvll8wxx0l-gst-plugins-bad-1.18.2.drv' failed with exit code 1
error: build of '/nix/store/1rlgmirl51ayivby585f69rvll8wxx0l-gst-plugins-bad-1.18.2.drv' failed
```
