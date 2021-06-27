From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] p4est, p4est-sc: init at current prev3-develop tip
Date: Sun, 27 Jun 2021 16:51:36 +0000
Message-ID: <128015.rc659348247@nixpkgs.nixlore.dev>
In-Reply-To: <128015.rc659192688@nixpkgs.nixlore.dev>
References: <128015@nixpkgs.nixlore.dev> <128015.rc659192688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128015#discussion_r659348247
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/p4est-sc/default.nix b/pkgs/development/libraries/science/math/p4est-sc/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  '';
> +  preConfigure = ''
> +    echo "2.8.0" > .tarball-version
> +    ${if mpiSupport then "unset CC" else ""}
> +  '';
> +
> +  configureFlags = [ ]
> +    ++ lib.optional debugEnable "--enable-debug"

lib.optional returns an empty array when false. You might want to consider using a common nix file and build the two packages from them. I think php and pythonPackages.pillow are two examples doing it like that.
