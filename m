From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: 1.13.0 -> 1.14.0
Date: Tue, 25 Apr 2023 04:07:44 +0000
Message-ID: <228011.rc1175985879@nixpkgs.nixlore.dev>
In-Reply-To: <228011.rc1175765696@nixpkgs.nixlore.dev>
References: <228011@nixpkgs.nixlore.dev> <228011.rc1175765696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228011#discussion_r1175985879
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
> @@ -240,7 +251,8 @@ python.pkgs.buildPythonApplication rec {
>    ]
>    ++ redis.optional-dependencies.hiredis
>    ++ twisted.optional-dependencies.tls
> -  ++ uvicorn.optional-dependencies.standard;
> +  ++ uvicorn.optional-dependencies.standard
> +  ++ lib.optional stdenv.hostPlatform.isx86 zxing_cpp; # Upstream only has this for x86 systems

For reference: This is why `zxing` isn't included for all architectures: https://github.com/paperless-ngx/paperless-ngx/pull/2903#issuecomment-1472714824
