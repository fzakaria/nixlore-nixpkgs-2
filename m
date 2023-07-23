From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Jupyter extensions: make sure to run tests (as much as possible)
Date: Sun, 23 Jul 2023 21:46:13 +0000
Message-ID: <244492.rc1271561983@nixpkgs.nixlore.dev>
In-Reply-To: <244492.patch.3f69b1cbfaf1@nixpkgs.nixlore.dev>
References: <244492@nixpkgs.nixlore.dev> <244492.patch.3f69b1cbfaf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244492#discussion_r1271561983
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyter-contrib-nbextensions/default.nix b/pkgs/development/python-modules/jupyter-contrib-nbextensions/default.nix
> @@ -25,6 +27,21 @@ buildPythonPackage rec {
>      lxml
>    ];
>  
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  checkInputs = [
> +    nose
> +  ];

```suggestion
  nativeCheckInputs = [
    nose
    pytestCheckHook
  ];
```
