From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Various cross compilation fixes
Date: Thu, 25 Aug 2022 01:20:56 +0000
Message-ID: <187797.rc954418610@nixpkgs.nixlore.dev>
In-Reply-To: <187797.patch.5e04a1fd5d80@nixpkgs.nixlore.dev>
References: <187797@nixpkgs.nixlore.dev> <187797.patch.5e04a1fd5d80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187797#discussion_r954418610
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -100,6 +100,10 @@ in stdenv.mkDerivation rec {
>    NIX_LDFLAGS = lib.optionalString x11Support "-lX11 -lXext "
>      + lib.optionalString stdenv.isDarwin "-framework CoreFoundation";
>  
> +  # These flags are not supported and cause the build
> +  # to fail, even when cross compilation itself works.
> +  dontAddWafCrossFlags = true;
> +

wayland-scanner has to be added to `nativeBuildInputs` when wayland is enabled
