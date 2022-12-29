From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] django-scim2: init at 0.17.3
Date: Thu, 29 Dec 2022 11:04:50 +0000
Message-ID: <207947.rc1058888276@nixpkgs.nixlore.dev>
In-Reply-To: <207947.patch.6a31f1b36c46@nixpkgs.nixlore.dev>
References: <207947@nixpkgs.nixlore.dev> <207947.patch.6a31f1b36c46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207947#discussion_r1058888276
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-scim2/default.nix b/pkgs/development/python-modules/django-scim2/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  nativeBuildInputs = [ pythonRelaxDepsHook ];
> +  pythonRelaxDeps = [
> +    "django"
> +  ];
> +
> +  pythonImportsCheck = [ "django_scim" ];
> +
> +  checkInputs = [  mock tox ];

```suggestion
  nativeBuildInputs = [
    pythonRelaxDepsHook
  ];
  
  pythonRelaxDeps = [
    "django"
  ];

  pythonImportsCheck = [
    "django_scim"
  ];

  checkInputs = [
    mock
    unittestCheckHook
  ];
```

- Move `nativeBuildInputs` above `buildInputs`
- Expand lists to multiple lines
- Use the `unittestCheckHook` to run the tests explicitly
- Passing `tox` should not be necessary
