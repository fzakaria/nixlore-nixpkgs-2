From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goredo: init at 1.21.0
Date: Wed, 29 Dec 2021 10:23:40 +0000
Message-ID: <141769.rc776254399@nixpkgs.nixlore.dev>
In-Reply-To: <141769.patch.4b960ba99593@nixpkgs.nixlore.dev>
References: <141769@nixpkgs.nixlore.dev> <141769.patch.4b960ba99593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141769#discussion_r776254399
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/goredo/default.nix b/pkgs/development/tools/build-managers/goredo/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  src = fetchurl {
> +    url = "http://www.goredo.cypherpunks.ru/download/${pname}-${version}.tar.zst";
> +    hash = "sha256-h882pt+xZWlhFLQar1kfmSAzMscwMXAajT6ezZl9P8M=";
> +  };
> +
> +  patches = [ ./fix-tests.diff ];
> +
> +  nativeBuildInputs = [ zstd ] ++ lib.optionals doCheck [ python3 perl ];

```suggestion
  nativeBuildInputs = [ zstd ];
  
  checkInputs = lib.optionals doCheck [ python3 perl ];
```
