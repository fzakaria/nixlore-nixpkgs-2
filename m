From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fastapi: fix build
Date: Tue, 11 May 2021 09:59:35 +0000
Message-ID: <122457.rc630026522@nixpkgs.nixlore.dev>
In-Reply-To: <122457.rc629497195@nixpkgs.nixlore.dev>
References: <122457@nixpkgs.nixlore.dev> <122457.rc629497195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122457#discussion_r630026522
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

Never mind, it works now. Though the test looks a little flaky:
https://github.com/bobbui/json-logging-python/blob/1e887ca1dc949893e1757d29dc8a1d75fccc8dd1/tests/smoketests/test_run_smoketest.py#L42-L55
