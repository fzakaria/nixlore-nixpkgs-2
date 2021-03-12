From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.importlib-metadata: 1.7.0 -> 3.4.0
Date: Fri, 12 Mar 2021 23:00:06 +0000
Message-ID: <113028.rc593497160@nixpkgs.nixlore.dev>
In-Reply-To: <113028.rc592715300@nixpkgs.nixlore.dev>
References: <113028@nixpkgs.nixlore.dev> <113028.rc592715300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113028#discussion_r593497160
X-GitHub-Login: graham33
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

Since importlib-metadata is built-in in python >=3.8, perhaps we could at least run the checks on python>=3.8?  Even though importlib-metadata is probably not that useful as a separate package for python>=3.8, it might still smoke out problems that would also be present for earlier python versions.

It looks like pluggy doesn't have the dependency for python>=3.8 (https://github.com/pytest-dev/pluggy/blob/0.13.1/setup.py#L40), so presumably the pluggy nix expression could be updated to break the cycle in that case.
