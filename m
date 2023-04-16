From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powertop: change substitute for xset
Date: Sun, 16 Apr 2023 19:55:40 +0000
Message-ID: <226461.rc1168010563@nixpkgs.nixlore.dev>
In-Reply-To: <226461.rc1167922491@nixpkgs.nixlore.dev>
References: <226461@nixpkgs.nixlore.dev> <226461.rc1167922491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226461#discussion_r1168010563
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/powertop/default.nix b/pkgs/os-specific/linux/powertop/default.nix
> @@ -32,7 +33,7 @@ stdenv.mkDerivation rec {
>  
>    postPatch = ''
>      substituteInPlace src/main.cpp --replace "/sbin/modprobe" "modprobe"
> -    substituteInPlace src/calibrate/calibrate.cpp --replace "/usr/bin/xset" "xset"
> +    substituteInPlace src/calibrate/calibrate.cpp --replace "/usr/bin/xset" "${lib.makeBinPath [ xorg.xset ]}/xset"

`lib.getExe pkg` will automatically give you `pkg/bin/executable-name` if the pkg is well-packaged.
It's better than doing `${xorg.xset}/bin/xset` manually, you can just replace it altogether: `${lib.getExe xorg.xset}`
