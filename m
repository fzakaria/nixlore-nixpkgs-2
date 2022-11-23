From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.tabula-py: build a self-contained package and fix missing pkg_resources
Date: Wed, 23 Nov 2022 17:18:08 +0000
Message-ID: <202554.rc1030708957@nixpkgs.nixlore.dev>
In-Reply-To: <202554.patch.d3fdb23b549f@nixpkgs.nixlore.dev>
References: <202554@nixpkgs.nixlore.dev> <202554.patch.d3fdb23b549f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202554#discussion_r1030708957
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tabula-py/default.nix b/pkgs/development/python-modules/tabula-py/default.nix
> @@ -24,6 +25,14 @@ buildPythonPackage rec {
> [...]
>    };
>  
> +  patches = [
> +    ./java-interpreter-path.patch
> +  ];
> +
> +  postPatch = ''
> +    sed -i 's|@JAVA@|${jre}/bin/java|g' $(find -name '*.py')

What python files need patching exactly? According to the patch only two.
