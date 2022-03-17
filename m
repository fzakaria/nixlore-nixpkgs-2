From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add python pandoc-xnos
Date: Thu, 17 Mar 2022 11:04:58 +0000
Message-ID: <164328.rc829000875@nixpkgs.nixlore.dev>
In-Reply-To: <164328.r912974394@nixpkgs.nixlore.dev>
References: <164328@nixpkgs.nixlore.dev> <164328.r912974394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164328#discussion_r829000875
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandoc-eqnos/default.nix b/pkgs/development/python-modules/pandoc-eqnos/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    owner = "tomduck";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-7GQdfGHhtQs6LZK+ZyMmcPSkoFfBWmATTMejMiFcS7Y=";
> +  };
> +
> +  propagatedBuildInputs = [ pandoc-xnos ];
> +

The upstream repo contains [tests](https://github.com/tomduck/pandoc-eqnos/tree/master/test) but it looks like that they need to be generated on the fly. Thus, don't run tests but check if the import works (`pythonImportsCheck`).

```suggestion

  # Different pandoc executables are not available
  doCheck = false;

  pythonImportsCheck = [
    "pandoc_eqnos"
  ];
```
