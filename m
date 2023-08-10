From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.tensorboardx: 2.5.1 -> 2.6.2; unbreak
Date: Thu, 10 Aug 2023 16:18:21 +0000
Message-ID: <248371.rc1290379225@nixpkgs.nixlore.dev>
In-Reply-To: <248371.patch.049f262c80d1@nixpkgs.nixlore.dev>
References: <248371@nixpkgs.nixlore.dev> <248371.patch.049f262c80d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248371#discussion_r1290379225
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorboardx/default.nix b/pkgs/development/python-modules/tensorboardx/default.nix
> @@ -105,9 +74,12 @@ buildPythonPackage rec {
> [...]
>    ];
>  
> +  pythonImportsCheck = [ "tensorboardX" ];
> +
>    meta = with lib; {
>      description = "Library for writing tensorboard-compatible logs";
> -    homepage = "https://github.com/lanpa/tensorboardX";
> +    homepage = "https://tensorboardx.readthedocs.io";

```suggestion
    homepage = "https://tensorboardx.readthedocs.io";
    downloadPage = "https://github.com/lanpa/tensorboardX";
```
How about adding `downloadPage`?
