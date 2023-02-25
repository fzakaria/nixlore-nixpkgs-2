From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubports-click: init at 22-02-2023
Date: Sat, 25 Feb 2023 10:05:12 +0000
Message-ID: <218182.rc1117898014@nixpkgs.nixlore.dev>
In-Reply-To: <218182.patch.e9c3f417dd0f@nixpkgs.nixlore.dev>
References: <218182@nixpkgs.nixlore.dev> <218182.patch.e9c3f417dd0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218182#discussion_r1117898014
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/click/default.nix b/pkgs/development/tools/click/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +  buildPhase = ''
> +    make
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out
> +    cp -r {bin,click_package,lib} $out
> +  '';

This is overriding phases without calling their `pre` and `post` hooks, and calling `make` without checking for & using parallelisation. If you use `format = "other"`, then most of this should already be working without overriding the phases. You should only have to add i.e. `configureFlags`, some packages & build hooks and maybe export some variables.

Edit: `$out/click_package` also doesn't seem to great, the package should be building a proper Python package under `$out/lib/python<version>/site-packages` if you set the correct envvars.
