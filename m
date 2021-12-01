From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.terraformpy
Date: Wed, 01 Dec 2021 14:17:01 +0000
Message-ID: <148084.rc760224869@nixpkgs.nixlore.dev>
In-Reply-To: <148084.rc759821495@nixpkgs.nixlore.dev>
References: <148084@nixpkgs.nixlore.dev> <148084.rc759821495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148084#discussion_r760224869
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mo_installer/default.nix b/pkgs/development/python-modules/mo_installer/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  SETUPTOOLS_SCM_PRETEND_VERSION = version;
> +
> +  nativeBuildInputs = [
> +    setuptools-scm
> +  ];
> +
> +  # contains no tests
> +  doCheck = false;

@jonringer I resolved this by removing the mo_installer package entirely. The tests for that package seem to fail and mo_installer was only a build time dependency in schematics that does not seem to be used.
