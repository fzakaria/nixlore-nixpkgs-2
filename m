From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libaom: Add support for butteraugli and vmaf tunes
Date: Sat, 11 Jun 2022 22:59:50 +0000
Message-ID: <159461.c1153013669@nixpkgs.nixlore.dev>
In-Reply-To: <159461@nixpkgs.nixlore.dev>
References: <159461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159461#issuecomment-1153013669
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 397724176b474080a09422fdc29d3fc85cd43f2a `libaom: Add support for butteraugli and vmaf tunes` broke `gst_all_1.gst-plugins-bad`:

```
$ nix build -f. gst_all_1.gst-plugins-bad -L
...
gst-plugins-bad> Run-time dependency openssl found: YES 1.1.1o
gst-plugins-bad> Run-time dependency libass found: YES 0.15.2
gst-plugins-bad> Run-time dependency aom found: NO
gst-plugins-bad> ext/aom/meson.build:1:0: ERROR: Could not generate cargs for aom:
gst-plugins-bad> Package libvmaf was not found in the pkg-config search path.
gst-plugins-bad> Perhaps you should add the directory containing `libvmaf.pc'
gst-plugins-bad> to the PKG_CONFIG_PATH environment variable
gst-plugins-bad> Package 'libvmaf', required by 'aom', not found
gst-plugins-bad> A full log can be found at /build/gst-plugins-bad-1.20.1/build/meson-logs/meson-log.txt
error: builder for '/nix/store/73pg3a1wmznsk0ypwny1jz4ympj3a16z-gst-plugins-bad-1.20.1.drv' failed with exit code 1;
       last 10 log lines:
       > Run-time dependency aom found: NO
       >
       > ext/aom/meson.build:1:0: ERROR: Could not generate cargs for aom:
       > Package libvmaf was not found in the pkg-config search path.
       > Perhaps you should add the directory containing `libvmaf.pc'
       > to the PKG_CONFIG_PATH environment variable
       > Package 'libvmaf', required by 'aom', not found
       >
       >
       > A full log can be found at /build/gst-plugins-bad-1.20.1/build/meson-logs/meson-log.txt
       For full logs, run 'nix log /nix/store/73pg3a1wmznsk0ypwny1jz4ympj3a16z-gst-plugins-bad-1.20.1.drv'.
```
