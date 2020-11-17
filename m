From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: 82.0.3 -> 83.0
Date: Tue, 17 Nov 2020 20:12:37 +0000
Message-ID: <104051.rc525480263@nixpkgs.nixlore.dev>
In-Reply-To: <104051.patch.80638ddc8475@nixpkgs.nixlore.dev>
References: <104051@nixpkgs.nixlore.dev> <104051.patch.80638ddc8475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104051#discussion_r525480263
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -73,7 +72,6 @@
>  }:
>  
>  assert stdenv.cc.libc or null != null;
> -assert pipewireSupport -> !waylandSupport || !webrtcSupport -> throw "pipewireSupport requires both wayland and webrtc support.";

Please do not just remove it. Disable it for now with a comment why we are disabling it and linking to this PR. I am very confident we will add it again in a matter of days/weeks. This will likely become a recurring theme as long as pipewire isn't stable. We have a lot of pipewire users and if those want to enable it again it shouldn't be reinventing everything again. :)
