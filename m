From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] googleearth-pro: fix xkb keyboard and use nixpkgs libs
Date: Sun, 25 Apr 2021 11:08:02 +0000
Message-ID: <120449.rc619797003@nixpkgs.nixlore.dev>
In-Reply-To: <120449.rc619791623@nixpkgs.nixlore.dev>
References: <120449@nixpkgs.nixlore.dev> <120449.rc619791623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120449#discussion_r619797003
X-GitHub-Login: mofrim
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

Ah, now I understand. I am also quite a beginner with nix :) So if you don't mind i have another question about the patching when I do `ldd googleearth-bin | grep ssl` now i get something like:
```
libssl.so.1.1 => /nix/store/yc41q33h5xrw1zbyw5hp1y1ga0jk9hwd-openssl-1.1.1k/lib/libssl.so.1.1 (0x00007f0965903000)
libcrypto.so.1.1 => /nix/store/yc41q33h5xrw1zbyw5hp1y1ga0jk9hwd-openssl-1.1.1k/lib/libcrypto.so.1.1 (0x00007f0965616000)
libssl.so.1.0.0 => /nix/store/gxzjr9h9vl2bngswd2w8d540xgmh4y1r-googleearth-pro-7.3.3.7786/opt/google/earth/pro/libssl.so.1.0.0 (0x00007f09618ee000)
```
does this mean, it now also uses the current nixpkg openssl and we could try removing the insecure `libssl-1.0.0` from the bundle?
