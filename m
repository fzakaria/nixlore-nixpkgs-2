From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] napalm: init at 3.3.1
Date: Mon, 31 Jan 2022 20:00:44 +0000
Message-ID: <156094.rc796019335@nixpkgs.nixlore.dev>
In-Reply-To: <156094.patch.bae61a5785fc@nixpkgs.nixlore.dev>
References: <156094@nixpkgs.nixlore.dev> <156094.patch.bae61a5785fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156094#discussion_r796019335
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ciscoconfparse/default.nix b/pkgs/development/python-modules/ciscoconfparse/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  patchPhase = ''
> +    patchShebangs tests
> +  '';
> +
> +  propagatedBuildInputs =
> +    [ passlib dnspython loguru toml ipaddr poetry black Fabric sphinx ];

For consistency as well:
```suggestion
  propagatedBuildInputs = [ passlib dnspython loguru toml ipaddr poetry black Fabric sphinx ];
```
Or
```suggestion
  propagatedBuildInputs = [
    passlib
    dnspython
    ...
  ];
```
