From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gurobi: 8.1.0 -> 9.1.2
Date: Tue, 27 Apr 2021 12:40:42 +0000
Message-ID: <120525.rc621168870@nixpkgs.nixlore.dev>
In-Reply-To: <120525.patch.e76cb06a99d2@nixpkgs.nixlore.dev>
References: <120525@nixpkgs.nixlore.dev> <120525.patch.e76cb06a99d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120525#discussion_r621168870
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/gurobi/default.nix b/pkgs/applications/science/math/gurobi/default.nix
> @@ -1,13 +1,11 @@
> [...]
> +stdenv.mkDerivation rec {
>    pname = "gurobi";
> -  version = "${majorVersion}.2";
> +  version = "9.1.2";
>  
>    src = with lib; fetchurl {
> -    url = "http://packages.gurobi.com/${versions.majorMinor version}/gurobi${version}_linux64.tar.gz";
> +    url = "https://packages.gurobi.com/${versions.majorMinor version}/gurobi${version}_linux64.tar.gz";

```suggestion
    url = "https://packages.gurobi.com/${lib.versions.majorMinor version}/gurobi${version}_linux64.tar.gz";
```
