From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gradio: init at 3.20.1
Date: Sun, 23 Jul 2023 17:57:04 +0000
Message-ID: <241558.rc1271505498@nixpkgs.nixlore.dev>
In-Reply-To: <241558.patch.cc2a41ee7517@nixpkgs.nixlore.dev>
References: <241558@nixpkgs.nixlore.dev> <241558.patch.cc2a41ee7517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241558#discussion_r1271505498
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markdown-it-py/default.nix b/pkgs/development/python-modules/markdown-it-py/default.nix
> @@ -36,6 +36,14 @@ buildPythonPackage rec {
> [...]
>    };
>  
> +  # fix downstrem usage of markdown-it-py[linkify]
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace \
> +        'linkify = ["linkify-it-py~=1.0"]' \
> +        'linkify = ["linkify-it-py"]'

```suggestion
      --replace 'linkify = ["linkify-it-py~=1.0"]' 'linkify = ["linkify-it-py"]'
```
