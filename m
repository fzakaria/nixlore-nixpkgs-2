From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2: 2.0.14 -> 2.0.16
Date: Sat, 21 Aug 2021 12:33:16 +0000
Message-ID: <133597.rc693349210@nixpkgs.nixlore.dev>
In-Reply-To: <133597.patch.f437b50b84dc@nixpkgs.nixlore.dev>
References: <133597@nixpkgs.nixlore.dev> <133597.patch.f437b50b84dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133597#discussion_r693349210
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12864,7 +12864,18 @@ with pkgs;
> [...]
> +    let
> +      # Break a dependency cycle
> +      customSDL2 = SDL2.override {
> +        pipewireSupport = false;
> +      };
> +    in callPackage ../development/libraries/pipewire {
> +      SDL2 = customSDL2;
> +      ffmpeg = ffmpeg.override {

This is the small ffmpeg, right? How long does it take to build? I am not sure if this is the best solution we have.
