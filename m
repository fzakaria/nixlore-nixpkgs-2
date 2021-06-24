From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmk: 0.0.45 -> 0.0.52
Date: Thu, 24 Jun 2021 22:16:25 +0000
Message-ID: <127863.rc658318423@nixpkgs.nixlore.dev>
In-Reply-To: <127863.rc657842334@nixpkgs.nixlore.dev>
References: <127863@nixpkgs.nixlore.dev> <127863.rc657842334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127863#discussion_r658318423
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qmk/default.nix b/pkgs/tools/misc/qmk/default.nix
> @@ -3,38 +3,59 @@
> [...]
> -  ];
> -
>    nativeBuildInputs = with python3.pkgs; [
> +    flake8
> +    nose2
> +    pep8-naming
>      setuptools-scm
> +    yapf

We should instead rebase and carry forward the patch from https://github.com/qmk/qmk_cli/pull/48.  Not only are they not real runtime requirements, they're also pinned to exact versions, which is going to be a maintenance headache.
https://github.com/qmk/qmk_cli/blob/master/setup.py#L67
