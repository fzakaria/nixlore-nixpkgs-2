From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goocanvas3: init at 3.0.0
Date: Wed, 04 Aug 2021 14:33:55 +0000
Message-ID: <132556.rc682675604@nixpkgs.nixlore.dev>
In-Reply-To: <132556.patch.7e36d73a31ca@nixpkgs.nixlore.dev>
References: <132556@nixpkgs.nixlore.dev> <132556.patch.7e36d73a31ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132556#discussion_r682675604
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/goocanvas/3.x.nix b/pkgs/development/libraries/goocanvas/3.x.nix
> @@ -0,0 +1,48 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "goocanvas";
> +  version = "3.0.0";
> +
> +  outputs = [ "out" "dev" "devdoc" ];
> +
> +  src = fetchurl {
> +    url = "mirror://gnome/sources/goocanvas/3.0/${pname}-${version}.tar.xz";

```suggestion
    url = "mirror://gnome/sources/goocanvas/${lib.versions.majorMinor version}/goocanvas-${version}.tar.xz";
```
