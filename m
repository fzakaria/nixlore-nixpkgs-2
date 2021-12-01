From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tarlz: init at 0.11
Date: Wed, 01 Dec 2021 15:35:02 +0000
Message-ID: <148157.rc760302136@nixpkgs.nixlore.dev>
In-Reply-To: <148157.patch.3044ba26b96c@nixpkgs.nixlore.dev>
References: <148157@nixpkgs.nixlore.dev> <148157.patch.3044ba26b96c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148157#discussion_r760302136
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/tarlz/default.nix b/pkgs/tools/archivers/tarlz/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  nativeBuildInputs = [ lzip texinfo ];
> +  buildInputs = [ lzlib ];
> +
> +  src = fetchurl {
> +    url = "mirror://savannah/lzip/${pname}/${pname}-${version}.tar.lz";
> +    sha256 = "sha256-PalRMerepfYDSaDs4irck+1v5Gy/vlB9CyU6omWUXlk=";
> +  };
> +

Fix cross-compilation:
```suggestion
  makeFlags = [ "CXX:=$(CXX)" ];

```
