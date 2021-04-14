From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oci-cli: init at 2.23.0
Date: Wed, 14 Apr 2021 12:35:55 +0000
Message-ID: <119412.rc613206746@nixpkgs.nixlore.dev>
In-Reply-To: <119412.patch.59c461352e58@nixpkgs.nixlore.dev>
References: <119412@nixpkgs.nixlore.dev> <119412.patch.59c461352e58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119412#discussion_r613206746
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oci/default.nix b/pkgs/development/python-modules/oci/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +    # Upstream PR to update cryptography: https://github.com/oracle/oci-python-sdk/pull/322
> +    substituteInPlace setup.py \
> +      --replace "cryptography==3.2.1" "cryptography"
> +
> +    # Tracking version pinning reason of pyOpenSSL in https://github.com/oracle/oci-python-sdk/issues/339
> +    substituteInPlace setup.py \
> +      --replace "pyOpenSSL>=17.5.0,<=19.1.0" "pyOpenSSL"

```suggestion
    substituteInPlace setup.py \
      --replace "configparser==4.0.2" "configparser" \
      --replace "cryptography==3.2.1" "cryptography" \
      --replace "pyOpenSSL>=17.5.0,<=19.1.0" "pyOpenSSL"
```
