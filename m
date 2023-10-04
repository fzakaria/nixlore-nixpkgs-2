From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] indilib: fix udev rules
Date: Wed, 04 Oct 2023 21:52:26 +0000
Message-ID: <258667.rc1346509358@nixpkgs.nixlore.dev>
In-Reply-To: <258667.rc1346432160@nixpkgs.nixlore.dev>
References: <258667@nixpkgs.nixlore.dev> <258667.rc1346432160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258667#discussion_r1346509358
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/astronomy/indilib/indi-firmware.nix b/pkgs/development/libraries/science/astronomy/indilib/indi-firmware.nix
> @@ -52,8 +57,17 @@ stdenv.mkDerivation rec {
>      done
>    '';
>  
> -  postFixup = ''
> -    rm $out/lib/udev/rules.d/99-fli.rules
> +  postFixup = lib.optionals stdenv.isLinux ''

done
