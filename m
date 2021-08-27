From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.prisma: init at 2.30.0
Date: Fri, 27 Aug 2021 23:20:42 +0000
Message-ID: <135934.rc697762616@nixpkgs.nixlore.dev>
In-Reply-To: <135934@nixpkgs.nixlore.dev>
References: <135934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135934#discussion_r697762616
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/prisma/default.nix b/pkgs/development/tools/database/prisma/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ openssl protobuf ];
> +
> +  preBuild = ''
> +    export PROTOC=${protobuf}/bin/protoc
> +    export PROTOC_INCLUDE="${protobuf}/include";
> +    export OPENSSL_DIR=${openssl.dev}

```suggestion
    export OPENSSL_DIR=${lib.getDev openssl}
```
