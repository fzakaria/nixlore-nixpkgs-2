From: "Myaats" <Myaats@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] steamos-devkit: init at 0.20221101
Date: Tue, 29 Nov 2022 09:09:41 +0000
Message-ID: <201671.rc1034478549@nixpkgs.nixlore.dev>
In-Reply-To: <201671.rc1034180166@nixpkgs.nixlore.dev>
References: <201671@nixpkgs.nixlore.dev> <201671.rc1034180166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201671#discussion_r1034478549
X-GitHub-Login: Myaats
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

It ignores symlinks, already tried. Which all comes back to the reason I was copying the script in the first place
