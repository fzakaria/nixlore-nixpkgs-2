From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv-unwrapped: build with meson
Date: Wed, 16 Nov 2022 10:41:38 +0000
Message-ID: <201379.rc1023824733@nixpkgs.nixlore.dev>
In-Reply-To: <201379.patch.683293089feb@nixpkgs.nixlore.dev>
References: <201379@nixpkgs.nixlore.dev> <201379.patch.683293089feb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201379#discussion_r1023824733
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -100,37 +99,31 @@ in stdenv.mkDerivation rec {
>    NIX_LDFLAGS = lib.optionalString x11Support "-lX11 -lXext "
>      + lib.optionalString stdenv.isDarwin "-framework CoreFoundation";

We don't need the LDFLAGS for darwin here anymore, we should check whether we can drop this for Linux aswell.
