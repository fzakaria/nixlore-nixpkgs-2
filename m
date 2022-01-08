From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.spacy: 3.2.1 fix
Date: Sat, 08 Jan 2022 23:14:26 +0000
Message-ID: <153771.rc780716267@nixpkgs.nixlore.dev>
In-Reply-To: <153771.r847201616@nixpkgs.nixlore.dev>
References: <153771@nixpkgs.nixlore.dev> <153771.r847201616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153771#discussion_r780716267
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yaspin/default.nix b/pkgs/development/python-modules/yaspin/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, buildPythonPackage
> +, termcolor
> +, pytest
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "yaspin";
> +  version = "2.1.0";

Minimal support Python release is [3.6](https://github.com/pavdmyt/yaspin/blob/master/pyproject.toml#L50).

```suggestion
  version = "2.1.0";

    disabled = pythonOlder "3.6";
```
