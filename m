From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zhixi: init at 2.1.3.1
Date: Tue, 03 Oct 2023 08:43:28 +0000
Message-ID: <258760.rc1343733604@nixpkgs.nixlore.dev>
In-Reply-To: <258760.r1654664189@nixpkgs.nixlore.dev>
References: <258760@nixpkgs.nixlore.dev> <258760.r1654664189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258760#discussion_r1343733604
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/zhixi/default.nix b/pkgs/applications/misc/zhixi/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +        lib.makeLibraryPath [ stdenv.cc.cc ]
> +      }" \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://www.zhixi.com/";
> +    description = "zhixi is a cross-platform mindmap and diagramming tool that is lightweight and easy to use";

The description must not start with the packages name:

https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes
