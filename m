From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dask-yarn: init at 0.9
Date: Wed, 23 Mar 2022 04:10:19 +0000
Message-ID: <165226.rc832830286@nixpkgs.nixlore.dev>
In-Reply-To: <165226.rc832811942@nixpkgs.nixlore.dev>
References: <165226@nixpkgs.nixlore.dev> <165226.rc832811942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165226#discussion_r832830286
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skein/skeinjar.nix b/pkgs/development/python-modules/skein/skeinjar.nix
> @@ -1,21 +1,19 @@
> [...]
>  
> -  nativeBuildInputs = [ maven ];
> -
> -  buildPhase = ''
> -    mvn --offline -f java/pom.xml package -Dmaven.repo.local="${skeinRepo}" -Dskein.version=${version} -Dversion=${version}
> -  '';
> +  dontUnpack = true;
> +  dontBuild = true;

`dontUnpack` is needed. `fetchURL` will try to extract the whl file and fail. Removed dontBuild.
