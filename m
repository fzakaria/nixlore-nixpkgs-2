From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.asyncua: init at 1.0.0
Date: Tue, 18 Oct 2022 20:53:34 +0000
Message-ID: <196552.rc998703140@nixpkgs.nixlore.dev>
In-Reply-To: <196552.patch.88707c9dc70e@nixpkgs.nixlore.dev>
References: <196552@nixpkgs.nixlore.dev> <196552.patch.88707c9dc70e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196552#discussion_r998703140
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asyncua/default.nix b/pkgs/development/python-modules/asyncua/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +, pytest-mock
> +, coverage
> +, asynctest
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "asyncua";
> +  version = "0.9.98";

I suggest to limit the package to Python releases which are not EOL.

```suggestion
  version = "0.9.98";
  format = "setuptools";

  disabled = pythonOlder "3.7";
```
