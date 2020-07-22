From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sh: 1.12.14 -> 1.13.1
Date: Wed, 22 Jul 2020 13:55:02 +0000
Message-ID: <93549.rc458810477@nixpkgs.nixlore.dev>
In-Reply-To: <93549.patch.c9c571a89fc5@nixpkgs.nixlore.dev>
References: <93549@nixpkgs.nixlore.dev> <93549.patch.c9c571a89fc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93549#discussion_r458810477
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sh/default.nix b/pkgs/development/python-modules/sh/default.nix
> @@ -1,41 +1,36 @@
> [...]
>  
>    postPatch = ''
>      sed -i 's#/usr/bin/env python#${python.interpreter}#' test.py
> +    sed -i 's#/bin/sleep#${coreutils.outPath}/bin/sleep#' test.py
>    '';
>  
> -  checkInputs = [ coverage lsof glibcLocales ];
> +  checkInputs = [ coreutils coverage lsof glibcLocales ];

core utils should be available during  the build. unfortunately don't have a powerful computer to test.
