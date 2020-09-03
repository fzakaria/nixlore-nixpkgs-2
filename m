From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python-keystoneclient: Init at 4.1.0 (+ all openstack dependencies)
Date: Thu, 03 Sep 2020 19:37:50 +0000
Message-ID: <96624.rc483210904@nixpkgs.nixlore.dev>
In-Reply-To: <96624.patch.0db32eaa1d7c@nixpkgs.nixlore.dev>
References: <96624@nixpkgs.nixlore.dev> <96624.patch.0db32eaa1d7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96624#discussion_r483210904
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/os-service-types/default.nix b/pkgs/development/python-modules/os-service-types/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    name = "pbr-5.5.0";
> +    src = fetchPypi {
> +      pname = "pbr";
> +      version = "5.5.0";
> +      sha256 = "1sl2w7zq33kzbh6im3lyl7jfwyddjkqmrx0y5b93v2n7a67xkgql";
> +    };
> +  });
> +in

having different versions of a python module can subtley break other packages at runtime.

This is only allowed with very few exceptions. Please try to remove it (relax version bounds on the package which is doing the pinning"
