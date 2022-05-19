From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pulumi: init at 3.25.1
Date: Thu, 19 May 2022 17:23:24 +0000
Message-ID: <163062.rc877330747@nixpkgs.nixlore.dev>
In-Reply-To: <163062.patch.3510fba9b0b7@nixpkgs.nixlore.dev>
References: <163062@nixpkgs.nixlore.dev> <163062.patch.3510fba9b0b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163062#discussion_r877330747
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pulumi/default.nix b/pkgs/development/python-modules/pulumi/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    patchShebangs .
> +    cd sdk/python/lib
> +
> +    substituteInPlace setup.py \
> +      --replace "{VERSION}" "${version}"
> +  '';
> +
> +  # disabled because tests try to fetch go packages from the net

Could probably be solved by building the go package in an extra derivation.
