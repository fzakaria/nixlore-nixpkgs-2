From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2: 2.0.14 -> 2.0.16
Date: Sat, 21 Aug 2021 15:47:54 +0000
Message-ID: <133597.rc693369791@nixpkgs.nixlore.dev>
In-Reply-To: <133597.rc693349210@nixpkgs.nixlore.dev>
References: <133597@nixpkgs.nixlore.dev> <133597.rc693349210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133597#discussion_r693369791
X-GitHub-Login: roedals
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

If by "small ffmpeg" you mean "not `ffmpeg-full`", then yes, this is the small ffmpeg. It takes 5 minutes and 4 seconds to build on my laptop. But I agree that this might not be the best solution.
