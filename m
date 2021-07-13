From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.crate: mark broken
Date: Tue, 13 Jul 2021 06:04:48 +0000
Message-ID: <130017.rc668452440@nixpkgs.nixlore.dev>
In-Reply-To: <130017.patch.ae94a0c644d6@nixpkgs.nixlore.dev>
References: <130017@nixpkgs.nixlore.dev> <130017.patch.ae94a0c644d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130017#discussion_r668452440
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/agate-sql/default.nix b/pkgs/development/python-modules/agate-sql/default.nix
> @@ -22,7 +22,10 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs = [ agate sqlalchemy ];
>  
> -  checkInputs = [ crate nose geojson ];
> +  # crate is broken with SQLAlchemy > 1.3
> +  # These tests rely on crate, and make the whole build fail
> +  #checkInputs = [ crate nose geojson ];
> +  doCheck = false;

checkInputs are effectful if checkPhase is disabled
```suggestion
  # crate is broken with SQLAlchemy > 1.3
  # These tests rely on crate, and make the whole build fail
  doCheck = false;
  checkInputs = [ crate nose geojson ];
 
```
