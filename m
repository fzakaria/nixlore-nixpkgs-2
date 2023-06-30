From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Drawterm: 2023-03-05 -> 2023-06-27, drawterm-wayland, and audio fixes
Date: Fri, 30 Jun 2023 15:08:13 +0000
Message-ID: <240170.rc1247977455@nixpkgs.nixlore.dev>
In-Reply-To: <240170.patch.d1f2d75d20bb@nixpkgs.nixlore.dev>
References: <240170@nixpkgs.nixlore.dev> <240170.patch.d1f2d75d20bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240170#discussion_r1247977455
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/drawterm/default.nix b/pkgs/tools/admin/drawterm/default.nix
> @@ -1,37 +1,93 @@
> [...]
> +  '';
> +
> +  makeFlags = [ "CONF=${plat}" ] ++ (if plat == "osx-cocoa" then [ "CC=clang" ] else []);
>  
> -  # TODO: macos
> -  makeFlags = [ "CONF=unix" ];
> +  postPatch = ''
> +    substituteInPlace gui-cocoa/Makefile --replace 'ibtool' '/usr/bin/ibtool'

You are sure about this? Usually we replace the other way around.
