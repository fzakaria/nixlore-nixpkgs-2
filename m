From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.importlib-metadata: 1.7.0 -> 3.4.0
Date: Thu, 11 Mar 2021 20:55:33 +0000
Message-ID: <113028.rc592715300@nixpkgs.nixlore.dev>
In-Reply-To: <113028.patch.3aa8b420a518@nixpkgs.nixlore.dev>
References: <113028@nixpkgs.nixlore.dev> <113028.patch.3aa8b420a518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113028#discussion_r592715300
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/importlib-metadata/2.nix b/pkgs/development/python-modules/importlib-metadata/2.nix
> @@ -0,0 +1,44 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ setuptools-scm ];
> +
> +  propagatedBuildInputs = [ zipp ]
> +    ++ lib.optionals (!isPy3k) [ pathlib2 contextlib2 configparser ];
> +
> +  doCheck = false; # Cyclic dependencies.

I thought removing one test gets rid of the cyclic dependency.
