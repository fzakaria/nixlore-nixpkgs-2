From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oci-cli: init at 2.23.0
Date: Wed, 14 Apr 2021 12:36:42 +0000
Message-ID: <119412.rc613207263@nixpkgs.nixlore.dev>
In-Reply-To: <119412.patch.a5a359aade83@nixpkgs.nixlore.dev>
References: <119412@nixpkgs.nixlore.dev> <119412.patch.a5a359aade83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119412#discussion_r613207263
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/oci-cli/default.nix b/pkgs/tools/admin/oci-cli/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    substituteInPlace setup.py \
> +      --replace "pyOpenSSL==19.1.0" "pyOpenSSL"
> +
> +    # https://github.com/oracle/oci-cli/issues/369
> +    substituteInPlace setup.py \
> +      --replace "PyYAML==5.3.1" "PyYAML"
> +    substituteInPlace setup.py \
> +      --replace "six==1.14.0" "six"

```suggestion
    substituteInPlace setup.py \
      --replace "configparser==4.0.2" "configparser" \
      --replace "cryptography==3.2.1" "cryptography" \
      --replace "pyOpenSSL==19.1.0" "pyOpenSSL" \
      --replace "PyYAML==5.3.1" "PyYAML" \
      --replace "six==1.14.0" "six"
```
