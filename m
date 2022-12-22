From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.emborg: init at 1.34
Date: Thu, 22 Dec 2022 21:13:27 +0000
Message-ID: <207188.rc1055854744@nixpkgs.nixlore.dev>
In-Reply-To: <207188.patch.b0d10bb3a2b6@nixpkgs.nixlore.dev>
References: <207188@nixpkgs.nixlore.dev> <207188.patch.b0d10bb3a2b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207188#discussion_r1055854744
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/quantiphy/default.nix b/pkgs/development/python-modules/quantiphy/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +, voluptuous
> +, quantiphy-eval
> +, rkm-codes
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "quantiphy";
> +  version = "2.18";

```suggestion
  version = "2.18";

   disabled = pythonOlder "3.6";
```

See https://github.com/KenKundert/quantiphy/blob/master/pyproject.toml#L30. I would suggest to stick to support Python releases for all new module. Thus, `disabled = pythonOlder "3.7";`.
