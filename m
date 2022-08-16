From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torpy: init at 1.1.6
Date: Tue, 16 Aug 2022 12:01:27 +0000
Message-ID: <180229.rc946688968@nixpkgs.nixlore.dev>
In-Reply-To: <180229.patch.d8c1d56cd474@nixpkgs.nixlore.dev>
References: <180229@nixpkgs.nixlore.dev> <180229.patch.d8c1d56cd474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180229#discussion_r946688968
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torpy/default.nix b/pkgs/development/python-modules/torpy/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +   ];
> +
> +  checkInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  # touches network
> +  pytestFlagsArray = [ "tests/" "--ignore=tests/integration" ];

```suggestion

  disabledTestPaths =[
    # requires network
    "--ignore=tests/integration"
  ];
```
The tests directory should be automatically found.
