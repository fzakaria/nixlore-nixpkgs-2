From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] WIP: pythonPackages.virtualenv: 16.7.9 -> 20.0.21 fix #66366
Date: Fri, 22 May 2020 22:44:44 +0000
Message-ID: <88613.rc429481629@nixpkgs.nixlore.dev>
In-Reply-To: <88613.rc429480655@nixpkgs.nixlore.dev>
References: <88613@nixpkgs.nixlore.dev> <88613.rc429480655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88613#discussion_r429481629
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/virtualenv/default.nix b/pkgs/development/python-modules/virtualenv/default.nix
> @@ -1,25 +1,38 @@
> [...]
> +    distlib
> +    filelock
> +    importlib-metadata
> +    importlib-resources
> +    pathlib2
> +    setuptools_scm
> +    six
> +  ];

Also setuptools_scm is used [only at build time](https://github.com/pypa/virtualenv/blob/20.0.21/setup.py#L8) and needn’t be propagated.
