From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.xdis: Fix build
Date: Thu, 18 Aug 2022 21:23:15 +0000
Message-ID: <187285.rc949614482@nixpkgs.nixlore.dev>
In-Reply-To: <187285.patch.fc6b3c45d5b8@nixpkgs.nixlore.dev>
References: <187285@nixpkgs.nixlore.dev> <187285.patch.fc6b3c45d5b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187285#discussion_r949614482
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xdis/default.nix b/pkgs/development/python-modules/xdis/default.nix
> @@ -35,20 +41,26 @@ buildPythonPackage rec {
>      "xdis"
>    ];
>  
> +  # import file mismatch:
> +  # imported module 'test_disasm' has this __file__ attribute:
> +  #   /build/source/pytest/test_disasm.py
> +  # which is not the same as the test file we want to collect:
> +  #   /build/source/test_unit/test_disasm.py

Both tests in this file appear to be missing their fixtures anyway.
