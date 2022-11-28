From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] steamos-devkit: init at 0.20221101
Date: Mon, 28 Nov 2022 18:30:02 +0000
Message-ID: <201671.rc1033912055@nixpkgs.nixlore.dev>
In-Reply-To: <201671.patch.c4e46d958cff@nixpkgs.nixlore.dev>
References: <201671@nixpkgs.nixlore.dev> <201671.patch.c4e46d958cff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201671#discussion_r1033912055
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/steamos-devkit/default.nix b/pkgs/development/tools/steamos-devkit/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +
> +    # These are various assets like scripts that steamos-devkit will copy to the remote device
> +    cp -R ./devkit-utils $out/${python3.sitePackages}/devkit-utils
> +
> +    ln -s ${steamos-devkit-bin} $out/bin/steamos-devkit
> +
> +    wrapProgram $out/bin/steamos-devkit \
> +      --prefix PYTHONPATH : $PYTHONPATH

Please take with a grain of salt: Non-dependence on packages that happen to be in user's PYTHONPATH is fragile. It relies on us placing _all_ the required stuff as its _prefix_ (and not suffix).

If we forget to add some dependency to propagatedBuildDeps, but all the users of this package just happen to be using it an environment that includes it in `$PYTHONPATH`, no one will notice anything's amiss.
