From: "majiru" <majiru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Drawterm: 2023-03-05 -> 2023-06-27, drawterm-wayland, and audio fixes
Date: Wed, 28 Jun 2023 19:43:53 +0000
Message-ID: <240170.rc1245683256@nixpkgs.nixlore.dev>
In-Reply-To: <240170.rc1245680288@nixpkgs.nixlore.dev>
References: <240170@nixpkgs.nixlore.dev> <240170.rc1245680288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240170#discussion_r1245683256
X-GitHub-Login: majiru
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

Not quite. The "unix" and "linux" here refer to the upstream drawterm build targets, not meta.platforms. The names are perhaps slightly misnomers. "unix" = x11 + OSS, "linux" = wayland + pipewire. So for nixos, which still defaults to X11. it makes more sense to use the "unix" upstream target.
