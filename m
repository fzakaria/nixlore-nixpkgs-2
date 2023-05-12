From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3: add some modules
Date: Fri, 12 May 2023 16:00:00 +0000
Message-ID: <230370.rc1192549355@nixpkgs.nixlore.dev>
In-Reply-To: <230370.patch.08e108bf1a1f@nixpkgs.nixlore.dev>
References: <230370@nixpkgs.nixlore.dev> <230370.patch.08e108bf1a1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230370#discussion_r1192549355
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openapi-python-client/default.nix b/pkgs/development/python-modules/openapi-python-client/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    jinja2
> +    black
> +    pydantic
> +    attrs
> +    isort
> +    shellingham
> +  ];
> +

```suggestion

  nativeCheckInputs = [
    pytest-mock
    pytestCheckHook
  ];
```

Enable tests here. 

https://github.com/openapi-generators/openapi-python-client/blob/main/pyproject.toml#L39C1-L50

We certainly don't need linters and typing stubs, but probably some pytest plugins, but not -cov.
