From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Switch to PyPA build, installer, and flit-core to build Python packages
Date: Wed, 02 Aug 2023 13:49:06 +0000
Message-ID: <245509.rc1281935698@nixpkgs.nixlore.dev>
In-Reply-To: <245509.patch.4bd44a0c8239@nixpkgs.nixlore.dev>
References: <245509@nixpkgs.nixlore.dev> <245509.patch.4bd44a0c8239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245509#discussion_r1281935698
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8,6 +8,16 @@
> [...]
> +      inherit (bootstrap) flit-core;
> +    });
> +    build = toPythonModule (callPackage ../development/python-modules/bootstrap/build {
> +      inherit (bootstrap) flit-core installer;
> +    });
> +  };
> +
>    bootstrapped-pip = toPythonModule (callPackage ../development/python-modules/bootstrapped-pip { });

Not sure if we should move this also into bootstrap
