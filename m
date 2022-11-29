From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] steamos-devkit: init at 0.20221101
Date: Tue, 29 Nov 2022 00:22:09 +0000
Message-ID: <201671.rc1034180166@nixpkgs.nixlore.dev>
In-Reply-To: <201671.patch.c4e46d958cff@nixpkgs.nixlore.dev>
References: <201671@nixpkgs.nixlore.dev> <201671.patch.c4e46d958cff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201671#discussion_r1034180166
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/steamos-devkit/default.nix b/pkgs/development/tools/steamos-devkit/default.nix
> @@ -0,0 +1,129 @@
> [...]
> +    cp -R ./devkit-utils $out/${python3.sitePackages}/devkit-utils
> +
> +    ln -s ${steamos-devkit-bin} $out/bin/steamos-devkit
> +
> +    wrapProgram $out/bin/steamos-devkit \
> +      --set PYTHONPATH $PYTHONPATH \
> +      --set PYTHONNOUSERSITE true
> +  '';

Why not use wrapPythonPrograms?
