From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make named fenics lib
Date: Sun, 07 Feb 2021 06:12:33 +0000
Message-ID: <112262.rc571554008@nixpkgs.nixlore.dev>
In-Reply-To: <112262.patch.cfc5413763ae@nixpkgs.nixlore.dev>
References: <112262@nixpkgs.nixlore.dev> <112262.patch.cfc5413763ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112262#discussion_r571554008
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fiat/default.nix b/pkgs/development/python-modules/fiat/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  src = fetchurl {
> +    url = "https://bitbucket.org/fenics-project/fiat/downloads/fiat-${version}.tar.gz";
> +    sha256 = "1sbi0fbr7w9g9ajr565g3njxrc3qydqjy3334vmz5xg0rd3106il";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [ numpy six sympy ];
> +
> +  checkInputs = with python3Packages; [ pytest ];

python3Packages is not allowed in python modules. Please use the same solution as shown below.
