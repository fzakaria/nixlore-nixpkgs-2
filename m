From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hjson: fix wrapper
Date: Mon, 07 Dec 2020 23:54:34 +0000
Message-ID: <105398.rc537924844@nixpkgs.nixlore.dev>
In-Reply-To: <105398.patch.60d8c843d6d9@nixpkgs.nixlore.dev>
References: <105398@nixpkgs.nixlore.dev> <105398.patch.60d8c843d6d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105398#discussion_r537924844
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hjson/default.nix b/pkgs/development/python-modules/hjson/default.nix
> @@ -15,6 +17,17 @@ buildPythonPackage rec {
>      sha256 = "1jc7j790rcqnhbrfj4lhnz3f6768dc55aij840wmx16jylfqpc2n";
>    };
>  
> +  nativeBuildInputs = [ makeWrapper pythonImportsCheckHook ];
> +
> +  pythonImportsCheck = [
> +    "hjson"
> +  ];

```suggestion
  pythonImportsCheck = [ "hjson" ];
```
