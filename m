From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bochs: move libtool to nativeBuildInputs
Date: Sat, 07 Aug 2021 10:38:17 +0000
Message-ID: <132952.rc684616944@nixpkgs.nixlore.dev>
In-Reply-To: <132952.patch.5a32b487b535@nixpkgs.nixlore.dev>
References: <132952@nixpkgs.nixlore.dev> <132952.patch.5a32b487b535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132952#discussion_r684616944
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/bochs/default.nix b/pkgs/applications/virtualization/bochs/default.nix
> @@ -23,21 +23,21 @@ stdenv.mkDerivation rec {
>    version = "2.7";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/project/bochs/bochs/${version}/bochs-${version}.tar.gz";
> +    url = "mirror://sourceforge/project/${pname}/${pname}/${version}/${pname}-${version}.tar.gz";

This makes getting the original URL very hard because someone needs to copy all the variables together. There is no actual benefit of re-using pname at every place the string is used and when the project moves/renames there usually needs to be more done than just changing pname.
