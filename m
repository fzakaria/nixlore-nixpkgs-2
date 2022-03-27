From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixODBCDrivers.redshift: init at 1.4.49.1000
Date: Sun, 27 Mar 2022 12:23:44 +0000
Message-ID: <156831.rc835899499@nixpkgs.nixlore.dev>
In-Reply-To: <156831.patch.6bfb28f90db9@nixpkgs.nixlore.dev>
References: <156831@nixpkgs.nixlore.dev> <156831.patch.6bfb28f90db9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156831#discussion_r835899499
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/unixODBCDrivers/default.nix b/pkgs/development/libraries/unixODBCDrivers/default.nix
> @@ -174,4 +174,45 @@
> [...]
> +
> +    src = fetchurl {
> +      url = "https://s3.amazonaws.com/redshift-downloads/drivers/odbc/1.4.45.1000/AmazonRedshiftODBC-64-bit-${version}.x86_64.deb";
> +      sha256 = "sha256-WCntyp+Him8huzTlIE/tPwnzBj6zyw7A3S8mz1gqeTU=";
> +    };
> +
> +    unpackPhase = ''
> +      ${dpkg}/bin/dpkg -x $src src

```suggestion
      dpkg -x $src src
```
Please add it to nativeBuildInputs
