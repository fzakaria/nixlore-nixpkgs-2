From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Drawterm: 2023-03-05 -> 2023-06-27, drawterm-wayland, and audio fixes
Date: Wed, 28 Jun 2023 19:40:11 +0000
Message-ID: <240170.rc1245680288@nixpkgs.nixlore.dev>
In-Reply-To: <240170.patch.d1f2d75d20bb@nixpkgs.nixlore.dev>
References: <240170@nixpkgs.nixlore.dev> <240170.patch.d1f2d75d20bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240170#discussion_r1245680288
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/drawterm/default.nix b/pkgs/tools/admin/drawterm/default.nix
> @@ -2,36 +2,50 @@
> [...]
>  
> -  buildInputs = [
> -    xorg.libX11
> -    xorg.libXt
> -  ];
> +  nativeBuildInputs = {
> +    linux = [ pkg-config wayland-scanner ];
> +    unix = [];

Is this depending on meta.platforms? If so we can just use that instead.
