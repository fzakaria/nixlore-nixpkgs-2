From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] googleearth-pro: fix xkb keyboard and use nixpkgs libs
Date: Mon, 26 Apr 2021 10:48:22 +0000
Message-ID: <120449.rc620183236@nixpkgs.nixlore.dev>
In-Reply-To: <120449.rc619791623@nixpkgs.nixlore.dev>
References: <120449@nixpkgs.nixlore.dev> <120449.rc619791623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120449#discussion_r620183236
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/googleearth-pro/default.nix b/pkgs/applications/misc/googleearth-pro/default.nix
> @@ -1,41 +1,54 @@
> [...]
> -    zlib
> -    fontconfig
> -    libproxy
> -    libxml2
> -    dbus
> -    gst_all_1.gstreamer
> -    gst_all_1.gst-plugins-base
> -  ];

Nope that's an issue. openssl 1.0.0 is old, unmaintained and has some security issues. Nixpkgs doesn't even have a derivation for it anymore. That's why its using googleearth's one, every dynamic libraries in /nix/store/.....-googleearth-pro/opt/google/earth/pro/ are from the deb file.

Thus the libssl.so.1.0.0 => /nix/store/gxzjr9h9vl2bngswd2w8d540xgmh4y1r-googleearth-pro-7.3.3.7786/**opt/google/earth/pro**/libssl.so.1.0.0 (0x00007f09618ee000)


However you're right on the two others. They're from nixpkgs.
