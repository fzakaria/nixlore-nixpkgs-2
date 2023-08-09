From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway-contrib: switch source to new separate repo
Date: Wed, 09 Aug 2023 18:07:12 +0000
Message-ID: <247578.rc1288996658@nixpkgs.nixlore.dev>
In-Reply-To: <247578.patch.ec22277ca6b5@nixpkgs.nixlore.dev>
References: <247578@nixpkgs.nixlore.dev> <247578.patch.ec22277ca6b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247578#discussion_r1288996658
X-GitHub-Login: primeos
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

nit/comment: I would usually keep `pname` at the top for readability (and to keep this diff smaller) but it's kinda irrelevant.
