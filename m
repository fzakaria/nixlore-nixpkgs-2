From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.liblzfse: init at 0.4.1
Date: Wed, 21 Apr 2021 00:51:08 +0000
Message-ID: <119990.rc617127991@nixpkgs.nixlore.dev>
In-Reply-To: <119990.patch.e2efd87f5ec6@nixpkgs.nixlore.dev>
References: <119990@nixpkgs.nixlore.dev> <119990.patch.e2efd87f5ec6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119990#discussion_r617127991
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/liblzfse/default.nix b/pkgs/development/python-modules/liblzfse/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "bb0b899b3830c02fdf3dbde48ea59611833f366fef836e5c32cf8145134b7d3d";
> +  };
> +
> +  preBuild = ''
> +    rm -rf lzfse
> +    ln -s ${pkgs.lzfse.src} lzfse

```suggestion
    ln -s ${lzfse.src} lzfse
```
