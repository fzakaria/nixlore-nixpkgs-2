From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.rdkit: init at 2020.09.3
Date: Wed, 23 Dec 2020 17:53:13 +0000
Message-ID: <107268.rc548090030@nixpkgs.nixlore.dev>
In-Reply-To: <107268.patch.4bbdff14c89a@nixpkgs.nixlore.dev>
References: <107268@nixpkgs.nixlore.dev> <107268.patch.4bbdff14c89a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107268#discussion_r548090030
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/coordgenlibs/default.nix b/pkgs/development/libraries/coordgenlibs/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "schrodinger";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "18s3y9v6x246hapxy0cy4srnll4qqzqfx003j551l5f27b2ng8fn";
> +  };
> +
> +  buildInputs = [ cmake boost zlib maeparser ];

to work for cross compilation
```suggestion
  nativeBuildInputs = [ cmake ];
  buildInputs = [ boost zlib maeparser ];
```
