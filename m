From: "invokesus" <invokesus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] remctl: init at 3.17
Date: Thu, 21 Jan 2021 14:00:07 +0000
Message-ID: <110336.rc561901734@nixpkgs.nixlore.dev>
In-Reply-To: <110336.rc561885253@nixpkgs.nixlore.dev>
References: <110336@nixpkgs.nixlore.dev> <110336.rc561885253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110336#discussion_r561901734
X-GitHub-Login: invokesus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/remctl/default.nix b/pkgs/development/python-modules/remctl/default.nix
> @@ -0,0 +1,12 @@
> [...]
> +  inherit (pkgs.remctl) pname version meta;
> +  src = pkgs.remctl.pythonsrc;
> +  postPatch = ''
> +    sed -i '/install_requires/d' setup.py
> +  '';
> +  buildInputs = [ pkgs.remctl ];
> +  checkInputs = [ pytest pytestrunner ];
> +  propagatedBuildInputs = if (!isPy3k) then [ typing ] else [ ];

I don't think isPy2k exists?

```
$ rg -m1 isPy2 pkgs/top-level/python-packages.nix
21:  inherit (python.passthru) isPy27 isPy35 isPy36 isPy37 isPy38 isPy39 isPy3k isPyPy pythonAtLeast pythonOlder;
````
