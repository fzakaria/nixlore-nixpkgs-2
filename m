From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Various Python package fixes after the migration to unittestCheckHook
Date: Tue, 23 Aug 2022 07:57:15 +0000
Message-ID: <187778.rc952277036@nixpkgs.nixlore.dev>
In-Reply-To: <187778.rc951398886@nixpkgs.nixlore.dev>
References: <187778@nixpkgs.nixlore.dev> <187778.rc951398886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187778#discussion_r952277036
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cymem/default.nix b/pkgs/development/python-modules/cymem/default.nix
> @@ -2,32 +2,30 @@
> [...]
>      cython
>    ];
> 
> -  prePatch = ''
> -    substituteInPlace setup.py \
> -      --replace "wheel>=0.32.0,<0.33.0" "wheel>=0.31.0"
> -  '';
> +  # ModuleNotFoundError: No module named 'cymem.cymem'

> @FRidh Why does this fix the issue? Upstream does what we do (execute pytest from the source directory) [in CI](https://github.com/explosion/cymem/blob/1ec862e8f8369b17e114fb1cb026b087f8cf7f93/azure-pipelines.yml#L92), and it passes just fine, so I'm confused as to why we need to do that. Note that I've tried with and without the `cymem` argument, and get the same result.

That's because they build in place. Bad practice.

> python setup.py build_ext --inplace

We need to move out of the directory because Python adds the current working directory to `sys.path` and so the source version without extension module gets seen and imported first.
