From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: alias vendorSha256 to vendorHash
Date: Thu, 25 May 2023 23:26:43 +0000
Message-ID: <225371.rc1206086153@nixpkgs.nixlore.dev>
In-Reply-To: <225371.patch.0e1d9c062ed6@nixpkgs.nixlore.dev>
References: <225371@nixpkgs.nixlore.dev> <225371.patch.0e1d9c062ed6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225371#discussion_r1206086153
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -19,10 +19,7 @@
>  #
>  # if vendorHash is null, then we won't fetch any dependencies and
>  # rely on the vendor folder within the source.
> -, vendorHash ? "_unset"
> -# same as vendorHash, but outputHashAlgo is hardcoded to sha256
> -# so regular base32 sha256 hashes work
> -, vendorSha256 ? "_unset"
> +, vendorHash ? args'.vendorSha256

```suggestion
, vendorHash ? args'.vendorSha256 or throw "buildGoModule: vendorHash is missing"
```

The default error message would be "vendorSha256 is missing" without the `or throw`

```
nix-repl> pkgs.buildGoModule { src = pkgs.emptyDirectory; name = "empty"; }
error: attribute 'vendorSha256' missing

       at /data/data/com.termux.nix/files/home/Projects/NixOS/nixpkgs/pkgs/build-support/go/module.nix:22:16:

           21| # rely on the vendor folder within the source.
           22| , vendorHash ? args'.vendorSha256
             |                ^
           23| # Whether to delete the vendor folder supplied with the source.
«derivation
```

Other than that, LGTM!
