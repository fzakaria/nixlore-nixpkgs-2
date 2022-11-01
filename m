From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] debian-devscripts: 2.16.8 -> 2.22.2, fix debchange editor
Date: Tue, 01 Nov 2022 20:31:14 +0000
Message-ID: <198837.rc1010871202@nixpkgs.nixlore.dev>
In-Reply-To: <198837.patch.a95a64b85f64@nixpkgs.nixlore.dev>
References: <198837@nixpkgs.nixlore.dev> <198837.patch.a95a64b85f64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198837#discussion_r1010871202
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/debian-devscripts/default.nix b/pkgs/tools/misc/debian-devscripts/default.nix
> @@ -1,25 +1,35 @@
> [...]
>      url = "mirror://debian/pool/main/d/devscripts/devscripts_${version}.tar.xz";
> -    sha256 = "0xy1nvqrnifx46g8ch69pk31by0va6hn10wpi1fkrsrgncanjjh1";
> +    hash = "sha256-Fflalt2JxqLS0gq0wy88pXCqiNvHj7sfP7fLwdSmUCs=";
>    };
>  
>    nativeBuildInputs = [ makeWrapper ];
> -  buildInputs = [ xz dpkg libxslt python setuptools curl gnupg diffutils ] ++
> +  buildInputs = [ xz dpkg libxslt python setuptools curl gnupg diffutils pkg-config bash-completion help2man ] ++

pkg-config in buildInputs? You are sure this is not executed at build time?
