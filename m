From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox: add pgo support
Date: Sun, 27 Mar 2022 14:44:42 +0000
Message-ID: <164646.rc835918009@nixpkgs.nixlore.dev>
In-Reply-To: <164646.rc835837167@nixpkgs.nixlore.dev>
References: <164646@nixpkgs.nixlore.dev> <164646.rc835837167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164646#discussion_r835918009
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -127,6 +128,7 @@
>  
>  assert stdenv.cc.libc or null != null;
>  assert pipewireSupport -> !waylandSupport || !webrtcSupport -> throw "pipewireSupport requires both wayland and webrtc support.";
> +assert pgoSupport -> !ltoSupport -> throw "PGO requires LTO, and currently only works on x86_64-linux.";

That check was due to the profdata being sourced from upstream. LTO changes stdenv to provide clang, which in turn allowed for the profdata to be reused from upstream. Since profdata is being generate from source the check does not matter here.

The configure error is because stdenv falls back to GCC when LTO is disabled. Ideally clang would be the default for LTO and non-LTO builds.
