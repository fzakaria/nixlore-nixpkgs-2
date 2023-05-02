From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: enable wayland
Date: Tue, 02 May 2023 22:27:42 +0000
Message-ID: <228061.rc1183104597@nixpkgs.nixlore.dev>
In-Reply-To: <228061.rc1182118042@nixpkgs.nixlore.dev>
References: <228061@nixpkgs.nixlore.dev> <228061.rc1182118042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228061#discussion_r1183104597
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -98,6 +112,9 @@ stdenv.mkDerivation rec {
>  
>    cmakeFlags =
>      [
> +      "-DWITH_GHOST_WAYLAND=ON"
> +#      "-DWITH_GHOST_WAYLAND_LIBDECOR=ON"
> +      "-DWITH_GHOST_WAYLAND_DYNLOAD=OFF"

The comment on this commit https://projects.blender.org/blender/blender/commit/e58e023e1a implies that setting it to OFF would prevent falling back to X11, maybe I am misunderstanding it, or it is written in a confusing way?

 > When enabled, systems without Wayland installed will fall back to X11.

In this case, we are not enabling it, therefore does that mean we cannot fallback to X11?
