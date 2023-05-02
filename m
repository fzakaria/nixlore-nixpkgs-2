From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: enable wayland
Date: Tue, 02 May 2023 22:48:53 +0000
Message-ID: <228061.rc1183115012@nixpkgs.nixlore.dev>
In-Reply-To: <228061.rc1182118042@nixpkgs.nixlore.dev>
References: <228061@nixpkgs.nixlore.dev> <228061.rc1182118042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228061#discussion_r1183115012
X-GitHub-Login: amarshall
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

My reading is that it will fallback when dynamically loading libwayland fails. I.e., it’s only talking about what happens in the ON state, and so we should be fine here.
