From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-grpc-web: init at 1.2.1
Date: Sat, 31 Jul 2021 09:43:50 +0000
Message-ID: <132095.rc680337188@nixpkgs.nixlore.dev>
In-Reply-To: <132095.patch.970b2d4c1052@nixpkgs.nixlore.dev>
References: <132095@nixpkgs.nixlore.dev> <132095.patch.970b2d4c1052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132095#discussion_r680337188
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/protoc-gen-grpc-web/default.nix b/pkgs/development/tools/protoc-gen-grpc-web/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  postPatch = ''
> +    cd ./javascript/net/grpc/web/
> +  '';
> +
> +  nativeBuildInputs = [ protobuf ];
> +
> +  installFlags = [ "PREFIX=$(out)" ];

(nit) Using `makeFlags` to apply this during the build as well would be more resilient to future changes, in case at some point the prefix needs to be known at build time.
