From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pydeck: init at 0.7.1
Date: Sat, 06 Nov 2021 10:58:56 +0000
Message-ID: <144854.rc744112148@nixpkgs.nixlore.dev>
In-Reply-To: <144854.patch.fb569d2b5638@nixpkgs.nixlore.dev>
References: <144854@nixpkgs.nixlore.dev> <144854.patch.fb569d2b5638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144854#discussion_r744112148
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydeck/default.nix b/pkgs/development/python-modules/pydeck/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +, pytest
> +, traitlets
> +}:
> +
> +buildPythonPackage rec {
> +    pname = "pydeck";
> +    version = "0.7.1";
> +

Only [Python 3.7](https://github.com/visgl/deck.gl/blob/master/bindings/pydeck/setup.py#L196) and up is supported.

```suggestion
    version = "0.7.1";

    disabled = pythonOlder "3.7";
```
