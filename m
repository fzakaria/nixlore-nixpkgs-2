From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] remctl: init at 3.17
Date: Wed, 11 May 2022 15:08:00 +0000
Message-ID: <110336.rc870437024@nixpkgs.nixlore.dev>
In-Reply-To: <110336.patch.f334e1e3bdc7@nixpkgs.nixlore.dev>
References: <110336@nixpkgs.nixlore.dev> <110336.patch.f334e1e3bdc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110336#discussion_r870437024
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/remctl/default.nix b/pkgs/development/python-modules/remctl/default.nix
> @@ -0,0 +1,15 @@
> [...]
> +    sed -i '/install_requires/d' setup.py
> +  '';
> +  buildInputs = [ remctl ];
> +  checkInputs = [ pytestCheckHook ];
> +  patches = [
> +    ./no-setup-requires-pytestrunner.patch
> +  ];
> +  propagatedBuildInputs = lib.optionals (isPy27) [ typing ];

```suggestion
  propagatedBuildInputs = lib.optionals (pythonOlder "3.5") [ typing ];
```
