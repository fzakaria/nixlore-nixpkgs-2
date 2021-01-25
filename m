From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] remctl: init at 3.17
Date: Mon, 25 Jan 2021 17:29:13 +0000
Message-ID: <110336.rc563906597@nixpkgs.nixlore.dev>
In-Reply-To: <110336.patch.f334e1e3bdc7@nixpkgs.nixlore.dev>
References: <110336@nixpkgs.nixlore.dev> <110336.patch.f334e1e3bdc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110336#discussion_r563906597
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/remctl/default.nix b/pkgs/development/python-modules/remctl/default.nix
> @@ -0,0 +1,12 @@
> [...]
> +buildPythonPackage {
> +  inherit (remctl) pname version meta;
> +  src = remctl.pythonsrc;
> +  postPatch = ''
> +    sed -i '/install_requires/d' setup.py
> +  '';
> +  buildInputs = [ pkgs.remctl ];
> +  checkInputs = [ pytestCheckHook pytestrunner ];

pytestrunner is deprecated. Can you try patching the dependency out and see if it still works?
