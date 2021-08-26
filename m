From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.pglast: 3.3 -> 3.4
Date: Thu, 26 Aug 2021 15:06:16 +0000
Message-ID: <135745.rc696722431@nixpkgs.nixlore.dev>
In-Reply-To: <135745.patch.df07d4e1a120@nixpkgs.nixlore.dev>
References: <135745@nixpkgs.nixlore.dev> <135745.patch.df07d4e1a120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135745#discussion_r696722431
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pglast/default.nix b/pkgs/development/python-modules/pglast/default.nix
> @@ -9,15 +9,11 @@
> [...]
> +  version = "3.4";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "d2288d9607097a08529d9165970261c1be956934e8a8f6d9ed2a96d9b8f03fc6";
>    };
>  
>    disabled = !isPy3k;

Please use pytestCheckHook and remove pytest-cov as we don't need to collect any cov data.
