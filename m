From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kotatogram-desktop: update tg_owt, fix build on Darwin & screensharing on Wayland
Date: Fri, 15 Apr 2022 20:47:02 +0000
Message-ID: <168746.rc851508325@nixpkgs.nixlore.dev>
In-Reply-To: <168746.patch.2be32fb551ca@nixpkgs.nixlore.dev>
References: <168746@nixpkgs.nixlore.dev> <168746.patch.2be32fb551ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168746#discussion_r851508325
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/tg_owt.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/tg_owt.nix
> @@ -61,6 +61,17 @@ stdenv.mkDerivation {
> [...]
> +    substituteInPlace src/modules/desktop_capture/linux/egl_dmabuf.cc \
> +      --replace '"libEGL.so.1"' '"${libGL}/lib/libEGL.so.1"'
> +    substituteInPlace src/modules/desktop_capture/linux/egl_dmabuf.cc \
> +      --replace '"libGL.so.1"' '"${libGL}/lib/libGL.so.1"'
> +    substituteInPlace src/modules/desktop_capture/linux/egl_dmabuf.cc \
> +      --replace '"libgbm.so.1"' '"${mesa}/lib/libgbm.so.1"'
> +    substituteInPlace src/modules/desktop_capture/linux/egl_dmabuf.cc \
> +      --replace '"libdrm.so.2"' '"${libdrm}/lib/libdrm.so.2"'

That could all be combined into one substituteInPlace
