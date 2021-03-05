From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curaengine_stable: fixup build on i686
Date: Fri, 05 Mar 2021 16:03:52 +0000
Message-ID: <115181.rc588420826@nixpkgs.nixlore.dev>
In-Reply-To: <115181.patch.4eb45c35daaf@nixpkgs.nixlore.dev>
References: <115181@nixpkgs.nixlore.dev> <115181.patch.4eb45c35daaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115181#discussion_r588420826
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/curaengine/stable.nix b/pkgs/applications/misc/curaengine/stable.nix
> @@ -13,6 +13,7 @@ stdenv.mkDerivation {
>  
>    postPatch = ''
>      sed -i 's,--static,,g' Makefile
> +    ${lib.optionalString stdenv.isi686 "sed -i 's,-flto,,g' -i Makefile"}

Can we use substituteInPlace instead? It notified us if the pattern no longer matches.
