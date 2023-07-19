From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Paddlepaddle init
Date: Wed, 19 Jul 2023 05:38:25 +0000
Message-ID: <243583.rc1267562718@nixpkgs.nixlore.dev>
In-Reply-To: <243583.patch.5940fb26cad4@nixpkgs.nixlore.dev>
References: <243583@nixpkgs.nixlore.dev> <243583.patch.5940fb26cad4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243583#discussion_r1267562718
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paddlepaddle/default.nix b/pkgs/development/python-modules/paddlepaddle/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    abi = pyShortVersion;
> +  } // hashAndPlatform);
> +in
> +buildPythonPackage {
> +  inherit pname version format src;
> +
> +  disabled = pythonOlder "3.9" || pythonAtLeast "3.11";
> +

```suggestion

  nativeBuildInputs = [
    autoPatchelfHook
  ];
  
  buildInputs = [
    openssl_1_1
    zlib
  ];
  
```

We can use `autoPatchelfHook` here.
However, openssl_1_1 is already deprecated in nixpkgs, so we need to do something about it.
