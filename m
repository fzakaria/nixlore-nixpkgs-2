From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Various Python package fixes after the migration to unittestCheckHook
Date: Mon, 22 Aug 2022 19:07:17 +0000
Message-ID: <187778.rc951811456@nixpkgs.nixlore.dev>
In-Reply-To: <187778.rc951398886@nixpkgs.nixlore.dev>
References: <187778@nixpkgs.nixlore.dev> <187778.rc951398886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187778#discussion_r951811456
X-GitHub-Login: winterqt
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

So if I cd into `cymem` in `preCheck`, everything works fine (without the `cymem` argument to pytest).

I just don't understand why this doesn't happen upstream... unless it's because they [install the package](https://github.com/explosion/cymem/blob/1ec862e8f8369b17e114fb1cb026b087f8cf7f93/azure-pipelines.yml#L82-L88) before running the tests -- which I guess is only required because this is a Cython module (otherwise `pytest` would fixup `sys.path` so the sources could be imported).

So since we also install it in the test environment (by adding it to `PYTHONPATH`), why is moving into that directory required? Clearly the tests are discovered just fine, and the package is installed whether we run the `cd` or not... so upstream's execution method should work fine, considering we install it just like they do.

Maybe pytest's `sys.path` modifying is conflicting with our installed copy when we're in the root dir, so it doesn't happen when we go one level down, or something??

*why is this so confusing*
