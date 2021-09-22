From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] menumaker,gnome-doc-utils: switch to python3
Date: Wed, 22 Sep 2021 01:32:17 +0000
Message-ID: <138736.rc713526820@nixpkgs.nixlore.dev>
In-Reply-To: <138736.rc712568206@nixpkgs.nixlore.dev>
References: <138736@nixpkgs.nixlore.dev> <138736.rc712568206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138736#discussion_r713526820
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/documentation/gnome-doc-utils/default.nix b/pkgs/development/tools/documentation/gnome-doc-utils/default.nix
> @@ -12,28 +12,46 @@ python2Packages.buildPythonApplication rec {
> [...]
> +  propagatedBuildInputs = [ python3Packages.libxml2 ];
>  
>    configureFlags = [ "--disable-scrollkeeper" ];
>  
>    preBuild = ''
> -    substituteInPlace xml2po/xml2po/Makefile --replace '-e "s+^#!.*python.*+#!$(PYTHON)+"' '-e "s\"^#!.*python.*\"#!$(PYTHON)\""'
> +    substituteInPlace xml2po/xml2po/Makefile \
> +      --replace '-e "s+^#!.*python.*+#!$(PYTHON)+"' '-e "s\"^#!.*python.*\"#!$(PYTHON)\""'

i removed it
