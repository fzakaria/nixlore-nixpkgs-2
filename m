From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asl: init at 142-bld211
Date: Wed, 03 Nov 2021 16:16:37 +0000
Message-ID: <144167.rc742109961@nixpkgs.nixlore.dev>
In-Reply-To: <144167.patch.2b6ba95a192d@nixpkgs.nixlore.dev>
References: <144167@nixpkgs.nixlore.dev> <144167.patch.2b6ba95a192d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144167#discussion_r742109961
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/asl/default.nix b/pkgs/development/compilers/asl/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  src = fetchzip {
> +    name = "${pname}-${version}";
> +    url = "http://john.ccac.rwth-aachen.de:8000/ftp/as/source/c_version/asl-current-${version}.tar.bz2";
> +    hash = "sha256-Sbm16JX7kC/7Ws7YgNBUXNqOCl6u+RXgfNjTODhCzSM=";
> +  };
> +
> +  nativeBuildInputs = lib.optional buildDocs [ tex ];

```suggestion
  nativeBuildInputs = lib.optionals buildDocs [ tex ];
```
