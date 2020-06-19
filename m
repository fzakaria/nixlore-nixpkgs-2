From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuptime: 4.1.0 -> 5.0.0
Date: Fri, 19 Jun 2020 22:25:26 +0000
Message-ID: <89235.rc443064962@nixpkgs.nixlore.dev>
In-Reply-To: <89235.rc443060702@nixpkgs.nixlore.dev>
References: <89235@nixpkgs.nixlore.dev> <89235.rc443060702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89235#discussion_r443064962
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/tuptime/default.nix b/pkgs/tools/system/tuptime/default.nix
> @@ -20,9 +20,14 @@ stdenv.mkDerivation rec {
> [...]
>      cp src/man/tuptime.1 $out/share/man/man1/
>  
> -    # upstream only ships this, there are more scripts there...
> -    mkdir -p $out/usr/share/doc/tuptime/contrib
> -    cp misc/scripts/uptimed-to-tuptime.py $out/usr/share/doc/tuptime/contrib/
> +    install -Dm 0755 $src/misc/scripts/db-tuptime-migrate-4.0-to-5.0.sh $out/share/tuptime/db-tuptime-migrate-4.0-to-5.0.sh
> +
> +    # no _tuptime group is created by the nixos module, only change the user

it seems like it's only setting group because usually the user is created with `useradd` without `-N`, i don't think the group is required

creating the group does seem like the neater solution
i hadn't done that before and i'm not sure of its impact
