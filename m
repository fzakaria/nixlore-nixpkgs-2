From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] menumaker,gnome-doc-utils: switch to python3
Date: Mon, 20 Sep 2021 22:54:09 +0000
Message-ID: <138736.rc712568206@nixpkgs.nixlore.dev>
In-Reply-To: <138736.patch.be9e94d42c87@nixpkgs.nixlore.dev>
References: <138736@nixpkgs.nixlore.dev> <138736.patch.be9e94d42c87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138736#discussion_r712568206
X-GitHub-Login: SuperSandro2000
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

Do you have any idea what this is doing? Can we add a comment with some info about it?
