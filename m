From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pulumi: init at 3.25.1
Date: Mon, 28 Mar 2022 13:36:20 +0000
Message-ID: <163062.rc836438515@nixpkgs.nixlore.dev>
In-Reply-To: <163062.patch.3510fba9b0b7@nixpkgs.nixlore.dev>
References: <163062@nixpkgs.nixlore.dev> <163062.patch.3510fba9b0b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163062#discussion_r836438515
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pulumi/default.nix b/pkgs/development/python-modules/pulumi/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +    substituteInPlace setup.py \
> +      --replace "$" "" \
> +      --replace "{VERSION}" "${version}"
> +  '';
> +
> +  # disabled because tests try to fetch go packages from the net
> +  doCheck = false;
> +  doInstallCheck = false;

I think we don't need this.
