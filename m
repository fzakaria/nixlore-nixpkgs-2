From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.natasha: init at 1.6.0
Date: Sun, 10 Sep 2023 09:02:36 +0000
Message-ID: <253417.rc1320727284@nixpkgs.nixlore.dev>
In-Reply-To: <253417.rc1320726239@nixpkgs.nixlore.dev>
References: <253417@nixpkgs.nixlore.dev> <253417.rc1320726239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253417#discussion_r1320727284
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slovnet/default.nix b/pkgs/development/python-modules/slovnet/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-AtIle9ybnMHSQr007iyGHGSPcIPveJj+FGirzDge95k=";
> +  };
> +
> +  propagatedBuildInputs = [ numpy navec razdel ];
> +  nativeCheckInputs = [ pytestCheckHook ];
> +  pytestFlagsArray = [ "tests/" ];
> +  disabledTestPaths = [ "tests/test_api.py" ];

I missed this.
> Some tests disabled due to sandbox unfriendly tests scripts, e.g. slovnet trying to download model binary artifacts.
```suggestion
  disabledTestPaths = [ 
    # tries to download model binary artifacts
    "tests/test_api.py"
  ];
```
