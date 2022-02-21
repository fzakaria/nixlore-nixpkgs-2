From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: rename name to pname&version
Date: Mon, 21 Feb 2022 22:46:01 +0000
Message-ID: <161280.rc811464366@nixpkgs.nixlore.dev>
In-Reply-To: <161280.patch.826c21549169@nixpkgs.nixlore.dev>
References: <161280@nixpkgs.nixlore.dev> <161280.patch.826c21549169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161280#discussion_r811464366
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/clmagma/default.nix b/pkgs/development/libraries/science/math/clmagma/default.nix
> @@ -32,8 +31,9 @@ let
> [...]
>    '';
> -in stdenv.mkDerivation {
> -  name = "clmagma-${version}";
> +in stdenv.mkDerivation rec {
> +  pname = "clmagma";
> +  version = "1.3.0";
>    src = fetchurl {
>      url = "http://icl.cs.utk.edu/projectsfiles/magma/cl/clmagma-${version}.tar.gz";

```suggestion
    url = "https://icl.cs.utk.edu/projectsfiles/magma/cl/clmagma-${version}.tar.gz";
```
Unrelated but the site supports https.
