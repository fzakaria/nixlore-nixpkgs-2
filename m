From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curaengine_stable: fixup build on i686
Date: Wed, 10 Mar 2021 10:14:05 +0000
Message-ID: <115181.rc591313466@nixpkgs.nixlore.dev>
In-Reply-To: <115181.rc588420826@nixpkgs.nixlore.dev>
References: <115181@nixpkgs.nixlore.dev> <115181.rc588420826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115181#discussion_r591313466
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/curaengine/stable.nix b/pkgs/applications/misc/curaengine/stable.nix
> @@ -13,6 +13,7 @@ stdenv.mkDerivation {
>  
>    postPatch = ''
>      sed -i 's,--static,,g' Makefile
> +    ${lib.optionalString stdenv.isi686 "sed -i 's,-flto,,g' -i Makefile"}

Thanks, done.
