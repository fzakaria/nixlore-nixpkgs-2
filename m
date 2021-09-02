From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.prisma: init at 2.30.0
Date: Thu, 02 Sep 2021 09:52:16 +0000
Message-ID: <135934.rc700930453@nixpkgs.nixlore.dev>
In-Reply-To: <135934.patch.4ca64dba657e@nixpkgs.nixlore.dev>
References: <135934@nixpkgs.nixlore.dev> <135934.patch.4ca64dba657e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135934#discussion_r700930453
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/prisma-engines/default.nix b/pkgs/development/tools/database/prisma-engines/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  buildInputs = [ openssl protobuf ];
> +
> +  preBuild = ''
> +    export PROTOC=${protobuf}/bin/protoc
> +    export PROTOC_INCLUDE="${protobuf}/include";
> +    export OPENSSL_DIR=${lib.getDev openssl}
> +    export OPENSSL_LIB_DIR=${openssl.out}/lib
> +  '';

Add a few more, from our own build setup:

```bash
export SQLITE_MAX_VARIABLE_NUMBER=250000
export SQLITE_MAX_EXPR_DEPTH=10000
```

So SQLite works as it does for the other targets.
