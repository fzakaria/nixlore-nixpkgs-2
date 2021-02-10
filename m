From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nmigen: update to current git HEAD
Date: Wed, 10 Feb 2021 19:22:23 +0000
Message-ID: <112614.rc574009847@nixpkgs.nixlore.dev>
In-Reply-To: <112614.rc573574894@nixpkgs.nixlore.dev>
References: <112614@nixpkgs.nixlore.dev> <112614.rc573574894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112614#discussion_r574009847
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nmigen/default.nix b/pkgs/development/python-modules/nmigen/default.nix
> @@ -16,35 +18,34 @@
> [...]
> -  propagatedBuildInputs = [ setuptools pyvcd jinja2 ];
> +  propagatedBuildInputs = [
> +    setuptools
> +    pyvcd
> +    jinja2
> +  ] ++
> +    lib.optional (pythonOlder "3.9") importlib-resources ++
> +    lib.optional (pythonOlder "3.8") importlib-metadata;

Done (separately, so I could squash it into the nmigen commit as a fixup and keep the commit history clean)
