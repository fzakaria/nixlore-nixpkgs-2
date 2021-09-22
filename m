From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] menumaker,gnome-doc-utils: switch to python3
Date: Wed, 22 Sep 2021 01:32:07 +0000
Message-ID: <138736.rc713526768@nixpkgs.nixlore.dev>
In-Reply-To: <138736.rc712568435@nixpkgs.nixlore.dev>
References: <138736@nixpkgs.nixlore.dev> <138736.rc712568435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138736#discussion_r713526768
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/documentation/gnome-doc-utils/default.nix b/pkgs/development/tools/documentation/gnome-doc-utils/default.nix
> @@ -12,28 +12,46 @@ python2Packages.buildPythonApplication rec {
> [...]
> +  # patchShebags didn't work on these
> +  postFixup = ''
> +    substituteInPlace $out/bin/gnome-doc-prepare \
> +      --replace " /bin/sh" "${bash}/bin/bash"
> +    substituteInPlace $out/bin/gnome-doc-tool \
> +      --replace "/bin/bash" "${bash}/bin/bash"
> +    # Do not propagate Python
> +    rm $out/nix-support/propagated-build-inputs

the python module is used during runtime so idk why that file is deleted. i removed that line
