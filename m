From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fastapi: fix build
Date: Mon, 10 May 2021 16:25:35 +0000
Message-ID: <122457.rc629500584@nixpkgs.nixlore.dev>
In-Reply-To: <122457.rc629497195@nixpkgs.nixlore.dev>
References: <122457@nixpkgs.nixlore.dev> <122457.rc629497195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122457#discussion_r629500584
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/json-logging/default.nix b/pkgs/development/python-modules/json-logging/default.nix
> @@ -29,11 +30,12 @@ buildPythonPackage rec {
> [...]
> -  checkInputs = [ wheel flask /*quart*/ sanic /*fastapi*/ uvicorn requests pytestCheckHook ];
> -  disabledTests = [ "quart" "fastapi" ];
> -  disabledTestPaths = [ "tests/test_fastapi.py" ];
> +  checkInputs = [ wheel flask /*quart*/ sanic fastapi uvicorn requests pytestCheckHook ];
> +  disabledTests = [
> +    "quart" # Quart is not packaged for Nixpkgs
> +  ] ++ lib.optionals (pythonAtLeast "3.9") [
> +    "test_api_example" # network access

Did urllib3 somehow change in Python 3.9 in a way such that local networking doesn't work in the sandbox anymore?
```
urllib3.exceptions.NewConnectionError: <urllib3.connection.HTTPConnection object at 0x7ffff50a5f70>: Failed to establish a new connection: [Errno 111] Connection refused
```
cc @FRidh @jonringer
