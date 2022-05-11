From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] remctl: init at 3.17
Date: Wed, 11 May 2022 15:07:49 +0000
Message-ID: <110336.rc870436749@nixpkgs.nixlore.dev>
In-Reply-To: <110336.patch.f334e1e3bdc7@nixpkgs.nixlore.dev>
References: <110336@nixpkgs.nixlore.dev> <110336.patch.f334e1e3bdc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110336#discussion_r870436749
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/remctl/default.nix b/pkgs/development/python-modules/remctl/default.nix
> @@ -0,0 +1,15 @@
> +{ lib, buildPythonPackage, isPy27, remctl, pytestCheckHook, pytestrunner, typing }:
> +
> +buildPythonPackage {
> +  inherit (remctl) pname version meta;
> +  src = remctl.pythonsrc;
> +  postPatch = ''
> +    sed -i '/install_requires/d' setup.py
> +  '';

We shouldn't remove this line.
