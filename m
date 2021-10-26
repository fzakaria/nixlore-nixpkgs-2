From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyjet: 1.6.0 -> 1.8.2
Date: Tue, 26 Oct 2021 09:44:49 +0000
Message-ID: <142921.rc736349507@nixpkgs.nixlore.dev>
In-Reply-To: <142921.patch.28e96b4352bb@nixpkgs.nixlore.dev>
References: <142921@nixpkgs.nixlore.dev> <142921.patch.28e96b4352bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142921#discussion_r736349507
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyjet/default.nix b/pkgs/development/python-modules/pyjet/default.nix
> @@ -2,26 +2,19 @@
> [...]
> -    for f in pyjet/src/*.{pyx,pxd}; do
> -      cython --cplus "$f"
> -    done
> -  '';
> -
>    propagatedBuildInputs = [ numpy ];
> +
>    checkInputs = [ pytest ];

This should use pytestCheckHook.
