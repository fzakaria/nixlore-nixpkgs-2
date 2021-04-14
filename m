From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oci-cli: init at 2.23.0
Date: Wed, 14 Apr 2021 17:26:26 +0000
Message-ID: <119412.rc613439137@nixpkgs.nixlore.dev>
In-Reply-To: <119412.patch.59c461352e58@nixpkgs.nixlore.dev>
References: <119412@nixpkgs.nixlore.dev> <119412.patch.59c461352e58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119412#discussion_r613439137
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oci/default.nix b/pkgs/development/python-modules/oci/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  '';
> +
> +  propagatedBuildInputs = [
> +    certifi configparser cryptography pyopenssl dateutil pytz
> +  ];
> +
> +  # Tests fail: https://github.com/oracle/oci-python-sdk/issues/164
> +  doCheck = false;

```suggestion
  doCheck = false;
  
  pythonImportsCheck = [ "oci" ];
```
