From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] googleearth-pro: fix xkb keyboard and use nixpkgs libs
Date: Sun, 25 Apr 2021 10:36:43 +0000
Message-ID: <120449.rc619792766@nixpkgs.nixlore.dev>
In-Reply-To: <120449.rc619791623@nixpkgs.nixlore.dev>
References: <120449@nixpkgs.nixlore.dev> <120449.rc619791623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120449#discussion_r619792766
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

I'm not an expert of canonical-derivation making but using the autoPatchelfhook was the easiest way to replace all the bundled dynamic libraries with nixpkgs' one. Now that the cleanup has been done, I could use back makeLibraryPath.
