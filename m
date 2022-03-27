From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox: add pgo support
Date: Sun, 27 Mar 2022 02:09:19 +0000
Message-ID: <164646.rc835837167@nixpkgs.nixlore.dev>
In-Reply-To: <164646.patch.51b0b802f6ce@nixpkgs.nixlore.dev>
References: <164646@nixpkgs.nixlore.dev> <164646.patch.51b0b802f6ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164646#discussion_r835837167
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -127,6 +128,7 @@
>  
>  assert stdenv.cc.libc or null != null;
>  assert pipewireSupport -> !waylandSupport || !webrtcSupport -> throw "pipewireSupport requires both wayland and webrtc support.";
> +assert pgoSupport -> !ltoSupport -> throw "PGO requires LTO, and currently only works on x86_64-linux.";

Taken from https://github.com/NixOS/nixpkgs/pull/129503/files#diff-e3657e151bc76a990d176c9eb753b319e2e39ca4bf1732a5c705ed060ea3a6b0R78

I'm not sure whether mentioning the platform here is really necessary, nor why LTO would be a requirement.

When I disable LTO configure errors out with

```
 0:05.77(B ERROR: Cannot use cross-language PGO with GCC.(B(B
```
