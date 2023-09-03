From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postgresql: move include directory to dev output
Date: Sun, 03 Sep 2023 16:33:27 +0000
Message-ID: <253149.rc1314286046@nixpkgs.nixlore.dev>
In-Reply-To: <253149.patch.01db732d7a4d@nixpkgs.nixlore.dev>
References: <253149@nixpkgs.nixlore.dev> <253149.patch.01db732d7a4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253149#discussion_r1314286046
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psycopg/default.nix b/pkgs/development/python-modules/psycopg/default.nix
> @@ -173,7 +176,7 @@ buildPythonPackage rec {
>      pytestCheckHook
>      postgresql
>    ]
> -  ++ lib.optional (stdenv.isLinux) postgresqlTestHook
> +  ++ lib.optional stdenv.isLinux postgresqlTestHook

```suggestion
  ++ lib.optionals stdenv.isLinux [ postgresqlTestHook ]
```
