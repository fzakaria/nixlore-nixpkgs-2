From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trino-python-client: init at 0.322.0
Date: Sun, 16 Apr 2023 13:24:51 +0000
Message-ID: <226258.rc1167924369@nixpkgs.nixlore.dev>
In-Reply-To: <226258.patch.0e72f5fab962@nixpkgs.nixlore.dev>
References: <226258@nixpkgs.nixlore.dev> <226258.patch.0e72f5fab962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226258#discussion_r1167924369
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trino-python-client/default.nix b/pkgs/development/python-modules/trino-python-client/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  pythonImportsCheck = [ "trino" ];
> +
> +  pytestFlagsArray = [
> +    # these all require a running trino instance
> +    "--deselect=tests/integration/test_types_integration.py"
> +    "--deselect=tests/integration/test_dbapi_integration.py"
> +    "--deselect=tests/integration/test_sqlalchemy_integration.py"

Use `disabledTestPaths` instead.
