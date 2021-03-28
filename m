From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyspread: fix build and simplify expression
Date: Sun, 28 Mar 2021 21:02:11 +0000
Message-ID: <117906.rc602932064@nixpkgs.nixlore.dev>
In-Reply-To: <117906.rc602926584@nixpkgs.nixlore.dev>
References: <117906@nixpkgs.nixlore.dev> <117906.rc602926584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117906#discussion_r602932064
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/pyspread/default.nix b/pkgs/applications/office/pyspread/default.nix
> @@ -1,42 +1,46 @@
> [...]
> +    wrapQtAppsHook
> +  ];
> +
> +  buildInputs = [
> +    qtsvg
> +  ];
> +
> +  propagatedBuildInputs = with python3.pkgs; [

> Is it to use `python3.pkgs` or `python3Packages`?

This only matters if you also input python(3) which could get mixed python versions when used together with python3Packages.

> It is to declare these packages explicitly at the input parameters, or to expose them via with?

If you do not declare them explicitly they cannot be easily overwritten.
