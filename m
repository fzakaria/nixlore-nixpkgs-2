From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Assorted fixes
Date: Mon, 25 Jul 2022 20:51:17 +0000
Message-ID: <182837.rc929288592@nixpkgs.nixlore.dev>
In-Reply-To: <182837.patch.31430665d0e6@nixpkgs.nixlore.dev>
References: <182837@nixpkgs.nixlore.dev> <182837.patch.31430665d0e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182837#discussion_r929288592
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysaml2/default.nix b/pkgs/development/python-modules/pysaml2/default.nix
> @@ -21,7 +22,16 @@
> [...]
> +  pymongo3 = pymongo.overridePythonAttrs(old: rec {
> +    version = "3.12.3";
> +    src = fetchPypi {
> +      pname = "pymongo";
> +      inherit version;
> +      sha256 = "sha256-ConK3ABipeU2ZN3gQ/bAlxcrjBxfAJRJAJUoL/mZWl8=";
> +    };
> +  });

This is not allowed in pythonPackages if the import name is the same as pymongo because if both packages end up in the same python env things will break.
