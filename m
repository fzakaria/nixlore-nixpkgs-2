From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] etebase-server: init at 0.7.0
Date: Tue, 19 Jan 2021 15:51:28 +0000
Message-ID: <104003.rc560280871@nixpkgs.nixlore.dev>
In-Reply-To: <104003.rc559859433@nixpkgs.nixlore.dev>
References: <104003@nixpkgs.nixlore.dev> <104003.rc559859433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104003#discussion_r560280871
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/drf-nested-routers/default.nix b/pkgs/development/python-modules/drf-nested-routers/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0rizimr0sxzspc8gn1fd2z1bp62x0wkkr29vwr4nbcg96dik4slx";
> +  };
> +
> +  propagateBuildInputs = [ setuptools ];
> +  buildInputs = [ django djangorestframework ];

I can move `django` to `propagateBuildInputs`, but if I move `djangorestframework` it'll fail:
```
  Executing pipInstallPhase
  /build/drf-nested-routers-0.92.5/dist /build/drf-nested-routers-0.92.5
  Processing ./drf_nested_routers-0.92.5-py2.py3-none-any.whl
  ERROR: Could not find a version that satisfies the requirement Django>=1.11 (from drf-nested-routers)
  ERROR: No matching distribution found for Django>=1.11
```
