From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add nplusone and pytest-pythonpath Python packages
Date: Wed, 29 Jul 2020 18:08:23 +0000
Message-ID: <94054.rc462490142@nixpkgs.nixlore.dev>
In-Reply-To: <94054.patch.9e3b4c8c59a5@nixpkgs.nixlore.dev>
References: <94054@nixpkgs.nixlore.dev> <94054.patch.9e3b4c8c59a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94054#discussion_r462490142
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-pythonpath/default.nix b/pkgs/development/python-modules/pytest-pythonpath/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  checkPhase = ''
> +    pytest
> +  '';
> +
> +  checkInputs = [ pytest ];
> +  propagatedBuildInputs = [ pytest ];

typical ordering:
```suggestion
  propagatedBuildInputs = [ pytest ];
  checkInputs = [ pytest ];

  checkPhase = ''
    pytest
  '';
```
