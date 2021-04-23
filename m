From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dyndnsc: 0.5.1 -> 0.6.1
Date: Fri, 23 Apr 2021 21:17:21 +0000
Message-ID: <120447.rc619500351@nixpkgs.nixlore.dev>
In-Reply-To: <120447.patch.98822ee896a3@nixpkgs.nixlore.dev>
References: <120447@nixpkgs.nixlore.dev> <120447.patch.98822ee896a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120447#discussion_r619500351
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/json-logging/default.nix b/pkgs/development/python-modules/json-logging/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  checkInputs = [ wheel flask connexion /*quart*/ sanic /*fastapi*/ uvicorn requests pytestCheckHook ];
> +  disabledTests = [ "quart" "fastapi" ];
> +  disabledTestPaths = [ "tests/test_fastapi.py" ];
> +  # Tests spawn servers and try to connect to them.
> +  __darwinAllowLocalNetworking = true;
> +
> +  meta = with lib; {
> +    description = "JSON Python logging";

This could be more descriptive.
