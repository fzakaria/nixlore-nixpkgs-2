From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyclip: init at 0.5.4
Date: Mon, 01 Nov 2021 13:08:29 +0000
Message-ID: <144031.rc740197098@nixpkgs.nixlore.dev>
In-Reply-To: <144031.patch.5d70e696220d@nixpkgs.nixlore.dev>
References: <144031@nixpkgs.nixlore.dev> <144031.patch.5d70e696220d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144031#discussion_r740197098
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyclip/default.nix b/pkgs/development/python-modules/pyclip/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "19ff9cgnfx03mbmy5zpbdi986ppx38a5jf97vkqnic4g5sd1qyrn";
> +  };
> +
> +  preConfigure = ''
> +    sed -i 's@docs/README.md@README.md@g' setup.py
> +  '';

Please use substituteInPlace and postPatch.
