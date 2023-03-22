From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.thinc: fix build
Date: Wed, 22 Mar 2023 14:23:11 +0000
Message-ID: <222275.rc1144896623@nixpkgs.nixlore.dev>
In-Reply-To: <222275.patch.101bfc9342d7@nixpkgs.nixlore.dev>
References: <222275@nixpkgs.nixlore.dev> <222275.patch.101bfc9342d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222275#discussion_r1144896623
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/thinc/default.nix b/pkgs/development/python-modules/thinc/default.nix
> @@ -71,6 +71,10 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
> 
> +  postPatch = ''
> +    substituteInPlace setup.cfg --replace "blis>=0.7.8,<0.8.0" "blis"

Note you can often use `pythonRelaxDepsHook` to relax or remove a dependency.
