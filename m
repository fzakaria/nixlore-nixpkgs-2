From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pipx: init at 0.15.5.0
Date: Mon, 24 Aug 2020 23:43:38 +0000
Message-ID: <96151.rc475968927@nixpkgs.nixlore.dev>
In-Reply-To: <96151.patch.1a173275016b@nixpkgs.nixlore.dev>
References: <96151@nixpkgs.nixlore.dev> <96151.patch.1a173275016b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96151#discussion_r475968927
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pipx/default.nix b/pkgs/development/python-modules/pipx/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  propagatedBuildInputs = [ userpath argcomplete packaging ];
> +
> +  postPatch = ''
> +    substituteInPlace tests/helpers.py \
> +      --replace 'assert getattr(sys, "base_prefix", sys.prefix) != sys.prefix, "Tests require venv"' ""
> +  '';
> +
> +  checkInputs = [ pytest ];

please use `pytestCheckHook`
```suggestion
  checkInputs = [ pytestCheckHook ];
```
