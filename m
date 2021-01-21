From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] remctl: init at 3.17
Date: Thu, 21 Jan 2021 13:37:15 +0000
Message-ID: <110336.rc561885253@nixpkgs.nixlore.dev>
In-Reply-To: <110336.patch.f334e1e3bdc7@nixpkgs.nixlore.dev>
References: <110336@nixpkgs.nixlore.dev> <110336.patch.f334e1e3bdc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110336#discussion_r561885253
X-GitHub-Login: SuperSandro2000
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

```suggestion
  propagatedBuildInputs = lib.optionals isPy2k)[ typing ];
```
