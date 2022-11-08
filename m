From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pre-commit-hooks: fix conditional dependency on tomli
Date: Tue, 08 Nov 2022 09:17:58 +0000
Message-ID: <200178.rc1016336724@nixpkgs.nixlore.dev>
In-Reply-To: <200178.patch.57953424f07c@nixpkgs.nixlore.dev>
References: <200178@nixpkgs.nixlore.dev> <200178.patch.57953424f07c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200178#discussion_r1016336724
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pre-commit-hooks/default.nix b/pkgs/development/python-modules/pre-commit-hooks/default.nix
> @@ -25,8 +25,7 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs = [
>      ruamel-yaml
> -    toml
> -  ];
> +  ] ++ (if (pythonOlder "3.11") then [tomli] else []);

```suggestion
  ] ++ lib.optionals (pythonOlder "3.11") [
    tomli
  ];
```
