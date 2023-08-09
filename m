From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway-contrib: switch source to new separate repo
Date: Wed, 09 Aug 2023 20:00:59 +0000
Message-ID: <247578.rc1289133323@nixpkgs.nixlore.dev>
In-Reply-To: <247578.rc1288996658@nixpkgs.nixlore.dev>
References: <247578@nixpkgs.nixlore.dev> <247578.rc1288996658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247578#discussion_r1289133323
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/contrib.nix b/pkgs/applications/window-managers/sway/contrib.nix
> @@ -14,13 +14,21 @@
> [...]
>  
>  grimshot = stdenv.mkDerivation rec {
> -  pname = "grimshot";
> -  version = sway-unwrapped.version;
> +  inherit version src;
>  
> -  src = sway-unwrapped.src;
> +  pname = "grimshot";

i feel good about the inherit line taking precedence over pname
or at least, having an inherit line in the middle of a mkDerivation would look worse to me
