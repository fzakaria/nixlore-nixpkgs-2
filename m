From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: enable wayland
Date: Tue, 02 May 2023 21:08:12 +0000
Message-ID: <228061.rc1183052802@nixpkgs.nixlore.dev>
In-Reply-To: <228061.rc1182118042@nixpkgs.nixlore.dev>
References: <228061@nixpkgs.nixlore.dev> <228061.rc1182118042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228061#discussion_r1183052802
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

According to upstream comments and documentation, _DYNLOAD=OFF means it can't start on Xorg whilst also containing the ability to start on Wayland. If we ship with _DYNLOAD=OFF this apparently means you can only launch Blender on Wayland.
