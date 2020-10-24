From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pygmt: init at 0.2.0
Date: Sat, 24 Oct 2020 00:32:03 +0000
Message-ID: <101507.rc511212486@nixpkgs.nixlore.dev>
In-Reply-To: <101507.rc511201067@nixpkgs.nixlore.dev>
References: <101507@nixpkgs.nixlore.dev> <101507.rc511201067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101507#discussion_r511212486
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygmt/default.nix b/pkgs/development/python-modules/pygmt/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace pygmt/clib/loading.py \
> +      --replace "env.get(\"GMT_LIBRARY_PATH\", \"\")" "env.get(\"GMT_LIBRARY_PATH\", \"${gmt}/lib\")"
> +  '';
> +
> +  propagatedBuildInputs = [ numpy netcdf4 pandas packaging xarray ];
> +
> +  doCheck = false; # requires network access

Thanks, added.
