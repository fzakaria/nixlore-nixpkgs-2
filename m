From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox: add pgo support
Date: Sun, 27 Mar 2022 09:35:39 +0000
Message-ID: <164646.rc835879348@nixpkgs.nixlore.dev>
In-Reply-To: <164646.rc835837167@nixpkgs.nixlore.dev>
References: <164646@nixpkgs.nixlore.dev> <164646.rc835837167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164646#discussion_r835879348
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -127,6 +128,7 @@
>  
>  assert stdenv.cc.libc or null != null;
>  assert pipewireSupport -> !waylandSupport || !webrtcSupport -> throw "pipewireSupport requires both wayland and webrtc support.";
> +assert pgoSupport -> !ltoSupport -> throw "PGO requires LTO, and currently only works on x86_64-linux.";

Might be a bit late but perhaps you could add a `firefox` prefix to these throws?

There is nothing worse than a random throw without any indication what package it might be from. Having to grep through nixpkgs shouldn't be the default.
