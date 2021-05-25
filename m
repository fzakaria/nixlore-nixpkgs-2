From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GIS: random bumps
Date: Tue, 25 May 2021 18:23:58 +0000
Message-ID: <124299.rc639072282@nixpkgs.nixlore.dev>
In-Reply-To: <124299.patch.06df299b9e85@nixpkgs.nixlore.dev>
References: <124299@nixpkgs.nixlore.dev> <124299.patch.06df299b9e85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124299#discussion_r639072282
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libspatialite/default.nix b/pkgs/development/libraries/libspatialite/default.nix
> @@ -1,34 +1,53 @@
> [...]
>    };
>  
>    nativeBuildInputs = [ pkg-config ];
>  
> -  buildInputs = [ libxml2 sqlite zlib proj geos libiconv ];
> +  buildInputs = [
> +    geos
> +    libiconv

probably doesn't matter since it's set to `null` on linux, but libiconv should be a darwin only
