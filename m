From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: ensure pipewire is only enabled with wayland & webrtc
Date: Fri, 01 Jan 2021 00:17:39 +0000
Message-ID: <99902.rc550710264@nixpkgs.nixlore.dev>
In-Reply-To: <99902.patch.a5a01d56a20e@nixpkgs.nixlore.dev>
References: <99902@nixpkgs.nixlore.dev> <99902.patch.a5a01d56a20e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99902#discussion_r550710264
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -69,6 +70,7 @@
>  }:
>  
>  assert stdenv.cc.libc or null != null;
> +assert pipewireSupport -> !waylandSupport || !webrtcSupport -> throw "pipewireSupport requires both wayland and webrtc support.";

```
assert pipewireSupport -> ((!waylandSupport || !webrtcSupport) -> throw "pipewireSupport requires both wayland and webrtc support.");
```
it is difficult to read without braces.
