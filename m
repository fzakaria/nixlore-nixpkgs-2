From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.ansible-runner: 2.3.1 -> 2.3.3
Date: Sun, 09 Jul 2023 14:05:10 +0000
Message-ID: <240818.rc1257488881@nixpkgs.nixlore.dev>
In-Reply-To: <240818.patch.d45387899136@nixpkgs.nixlore.dev>
References: <240818@nixpkgs.nixlore.dev> <240818.patch.d45387899136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240818#discussion_r1257488881
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible/core.nix b/pkgs/development/python-modules/ansible/core.nix
> @@ -64,7 +69,16 @@ buildPythonPackage rec {
> [...]
> +  ] ++ lib.optionals (pythonOlder "3.10") [
> +    importlib-resources
> +  ];
> +
> +  pythonRelaxDeps = if (pythonOlder "3.10") then
> +    ["importlib-resources"]
> +  else
> +    null;

```suggestion
  pythonRelaxDeps = lib.optionals (pythonOlder "3.10") [
    "importlib-resources"
  ];
```
