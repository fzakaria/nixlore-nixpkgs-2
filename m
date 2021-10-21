From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] treewide: fix cffi-related cross-compilation
Date: Thu, 21 Oct 2021 18:38:41 +0000
Message-ID: <142301.rc733952140@nixpkgs.nixlore.dev>
In-Reply-To: <142301.rc733585734@nixpkgs.nixlore.dev>
References: <142301@nixpkgs.nixlore.dev> <142301.rc733585734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142301#discussion_r733952140
X-GitHub-Login: SuperSandro2000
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

If you overwrite checkPhase then pytestCheckHook does nothing.
