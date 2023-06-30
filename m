From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pysubs2: init at 1.6.1
Date: Fri, 30 Jun 2023 02:00:20 +0000
Message-ID: <238877.rc1247327947@nixpkgs.nixlore.dev>
In-Reply-To: <238877.patch.cc6cb7058303@nixpkgs.nixlore.dev>
References: <238877@nixpkgs.nixlore.dev> <238877.patch.cc6cb7058303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238877#discussion_r1247327947
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysubs2/default.nix b/pkgs/development/python-modules/pysubs2/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    setuptools
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pythonImportsCheckHook
> +  ];
> +

```suggestion
  ];

  pythonImportsCheck = [
    "pysub"
  ];
```
Thanks for adding pythonImportsCheck.
`pythonImportsCheckHook` is already included in nativeBuildInputs. 
https://github.com/NixOS/nixpkgs/blob/d37f585a546c35cf800840c96f690fdb351a7a91/pkgs/development/interpreters/python/mk-python-derivation.nix#L195-L197
So there is no need to add it here.
Use it like this.
