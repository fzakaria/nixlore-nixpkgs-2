From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py-cid: init at 0.3.0
Date: Sat, 13 Feb 2021 00:30:46 +0000
Message-ID: <112940.rc575588272@nixpkgs.nixlore.dev>
In-Reply-To: <112940.patch.74a5c3bebae8@nixpkgs.nixlore.dev>
References: <112940@nixpkgs.nixlore.dev> <112940.patch.74a5c3bebae8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112940#discussion_r575588272
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-cid/default.nix b/pkgs/development/python-modules/py-cid/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-aN7ee25ghKKa90+FoMDCdGauToePc5AzDLV3tONvh4U=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace setup.py --replace "base58>=1.0.2,<2.0" "base58>=1.0.2"
> +    substituteInPlace setup.py --replace "py-multihash>=0.2.0,<1.0.0" "py-multihash>=0.2.0"
> +    substituteInPlace setup.py --replace "'pytest-runner'," ""

```suggestion
    substituteInPlace setup.py \
      --replace "base58>=1.0.2,<2.0" "base58>=1.0.2" \
      --replace "py-multihash>=0.2.0,<1.0.0" "py-multihash>=0.2.0" \
      --replace "'pytest-runner'," ""
```
