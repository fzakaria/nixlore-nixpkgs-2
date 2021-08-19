From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.omegaconf: 1.4.1 -> 2.1.0
Date: Thu, 19 Aug 2021 17:28:28 +0000
Message-ID: <134745.rc692342110@nixpkgs.nixlore.dev>
In-Reply-To: <134745.patch.6ae24c90f0b9@nixpkgs.nixlore.dev>
References: <134745@nixpkgs.nixlore.dev> <134745.patch.6ae24c90f0b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134745#discussion_r692342110
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hydra/default.nix b/pkgs/development/python-modules/hydra/default.nix
> @@ -1,24 +1,26 @@
> [...]
> +    sha256 = "sha256-fpsgz//wHPeT9SQR59ob0ZOAwGFeEyQIONoXxs8s6cM=";
>    };
>  
> -  checkInputs = [ pytest ];
> -  propagatedBuildInputs = [ omegaconf ] ++ lib.optional isPy27 pathlib2;
> +  nativeBuildInputs = [ jre_headless ];
> +  checkInputs = [ pytestCheckHook omegaconf ];
> +  propagatedBuildInputs = [ omegaconf antlr4-python3-runtime ] ++ lib.optional (pythonOlder "3.9") [ importlib-resources ];

```suggestion
  propagatedBuildInputs = [ omegaconf antlr4-python3-runtime ]
    ++ lib.optional (pythonOlder "3.9") [ importlib-resources ];
```
