From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pallets-sphinx-theme: init at 2.0.2
Date: Mon, 29 Aug 2022 23:27:51 +0000
Message-ID: <172731.rc957872333@nixpkgs.nixlore.dev>
In-Reply-To: <172731.patch.a698615e1d02@nixpkgs.nixlore.dev>
References: <172731@nixpkgs.nixlore.dev> <172731.patch.a698615e1d02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172731#discussion_r957872333
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pallets-sphinx-themes/default.nix b/pkgs/development/python-modules/pallets-sphinx-themes/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo = "pallets-sphinx-themes";
> +    rev = version;
> +    sha256 = "0nvznv6abmkkda2fahydd4rykd94rmz74hx5aypv6j22zvf5pj8b";
> +  };
> +
> +  propagatedBuildInputs = [ packaging sphinx ];
> +
> +  pythonImportsCheck = [ "pallets_sphinx_themes" ];

```suggestion
  pythonImportsCheck = [ "pallets_sphinx_themes" ];
  
  doCheck = false;
```

There are no tests, so we should disable the check phase.
