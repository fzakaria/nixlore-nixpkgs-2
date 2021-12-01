From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tarlz: init at 0.11
Date: Wed, 01 Dec 2021 15:32:45 +0000
Message-ID: <148157.rc760299874@nixpkgs.nixlore.dev>
In-Reply-To: <148157.patch.db1e80b38a33@nixpkgs.nixlore.dev>
References: <148157@nixpkgs.nixlore.dev> <148157.patch.db1e80b38a33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148157#discussion_r760299874
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lzlib/default.nix b/pkgs/development/libraries/lzlib/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  nativeBuildInputs = [ texinfo ];
> +
> +  src = fetchurl {
> +    url = "mirror://savannah/lzip/${pname}/${pname}-${version}.tar.gz";
> +    sha256 = "sha256-HWq3gApbQ+Vv0gYH/Sz9qeVQNQ3JX1vrakzhT4W0EEM=";
> +  };
> +

Fix cross-compilation:
```suggestion
  makeFlags = [ "AR:=$(AR)" "CC:=$(CC)" ];

```
