From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Various Python package fixes after the migration to unittestCheckHook
Date: Mon, 22 Aug 2022 17:17:11 +0000
Message-ID: <187778.rc951694650@nixpkgs.nixlore.dev>
In-Reply-To: <187778.rc951398886@nixpkgs.nixlore.dev>
References: <187778@nixpkgs.nixlore.dev> <187778.rc951398886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187778#discussion_r951694650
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

I think that can be worked around pretty easily (not to say it'll be clean, but it'll work), but I'd like to understand why we have to deviate from upstream (and other packages that use pytest) before implementing it.
