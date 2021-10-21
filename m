From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] treewide: fix cffi-related cross-compilation
Date: Thu, 21 Oct 2021 18:13:04 +0000
Message-ID: <142301.rc733933944@nixpkgs.nixlore.dev>
In-Reply-To: <142301.rc733585734@nixpkgs.nixlore.dev>
References: <142301@nixpkgs.nixlore.dev> <142301.rc733585734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142301#discussion_r733933944
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cairocffi/generic.nix b/pkgs/development/python-modules/cairocffi/generic.nix
> @@ -23,8 +23,20 @@ buildPythonPackage rec {
>      fontDirectories = [ freefont_ttf ];
>    };
>  
> -  checkInputs = [ numpy pytest pytest-runner glibcLocales ];
>    propagatedBuildInputs = [ cairo cffi ] ++ lib.optional withXcffib xcffib;
> +  propagatedNativeBuildInputs = [ cffi ];
> +
> +  # pytestCheckHook does not work

> It is overwritten in line 41.

i did try removing the checkPhase but it didn't work
