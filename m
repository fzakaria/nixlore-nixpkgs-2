From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: cleanup of "inherit version;"
Date: Sat, 17 Jul 2021 20:22:47 +0000
Message-ID: <130472.rc671739733@nixpkgs.nixlore.dev>
In-Reply-To: <130472.patch.e023025ee026@nixpkgs.nixlore.dev>
References: <130472@nixpkgs.nixlore.dev> <130472.patch.e023025ee026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130472#discussion_r671739733
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nss/3.53.nix b/pkgs/development/libraries/nss/3.53.nix
> @@ -4,23 +4,20 @@
> [...]
>  
>    src = fetchurl {
> -    url = "mirror://mozilla/security/nss/releases/NSS_${underscoreVersion}_RTM/src/${pname}-${version}.tar.gz";
> +    url = "mirror://mozilla/security/nss/releases/NSS_${lib.replaceStrings ["."] ["_"] version}_RTM/src/${pname}-${version}.tar.gz";
>      sha256 = "05jk65x3zy6q8lx2djj8ik7kg741n88iy4n3bblw89cv0xkxxk1d";
>    };
>  
> +  nssPEM = fetchurl {

I think if you move this back into the let in we can avoid some rebuilds.
