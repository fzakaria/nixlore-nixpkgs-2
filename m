From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] menumaker,gnome-doc-utils: switch to python3
Date: Wed, 22 Sep 2021 01:31:30 +0000
Message-ID: <138736.rc713526561@nixpkgs.nixlore.dev>
In-Reply-To: <138736.rc712568499@nixpkgs.nixlore.dev>
References: <138736@nixpkgs.nixlore.dev> <138736.rc712568499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138736#discussion_r713526561
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/documentation/gnome-doc-utils/default.nix b/pkgs/development/tools/documentation/gnome-doc-utils/default.nix
> @@ -12,28 +12,46 @@ python2Packages.buildPythonApplication rec {
> [...]
>  
> -  propagatedBuildInputs = [ libxml2Python ];
> +  # patchShebags didn't work on these
> +  postFixup = ''
> +    substituteInPlace $out/bin/gnome-doc-prepare \
> +      --replace " /bin/sh" "${bash}/bin/bash"
> +    substituteInPlace $out/bin/gnome-doc-tool \
> +      --replace "/bin/bash" "${bash}/bin/bash"

i added bash to buildInputs and it works now
