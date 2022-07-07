From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.scipy: 1.8.0 -> 1.9.0rc2
Date: Thu, 07 Jul 2022 22:10:33 +0000
Message-ID: <180243.rc916317466@nixpkgs.nixlore.dev>
In-Reply-To: <180243.patch.0fc596de43eb@nixpkgs.nixlore.dev>
References: <180243@nixpkgs.nixlore.dev> <180243.patch.0fc596de43eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180243#discussion_r916317466
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/meson-python/default.nix b/pkgs/development/python-modules/meson-python/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  # Ugly work-around. Drop ninja dependency.
> +  # We already have ninja, but it comes without METADATA.
> +  # Building ninja-python-distributions is the way to go.
> +  postPatch = ''
> +    substituteInPlace pyproject.toml --replace "'ninja'," ""
> +  '';
> +

We aren't executing the tests, are we? https://github.com/FFY00/meson-python
