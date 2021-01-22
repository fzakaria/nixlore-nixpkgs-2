From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] pythonPackages.virtualenv: 20.2.1 -> 20.3.1
Date: Fri, 22 Jan 2021 13:10:58 +0000
Message-ID: <110474.rc562620216@nixpkgs.nixlore.dev>
In-Reply-To: <110474.patch.e975b7508269@nixpkgs.nixlore.dev>
References: <110474@nixpkgs.nixlore.dev> <110474.patch.e975b7508269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110474#discussion_r562620216
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/virtualenv/default.nix b/pkgs/development/python-modules/virtualenv/default.nix
> @@ -47,10 +54,34 @@ buildPythonPackage rec {
> [...]
> +    flaky
> +    pytest-freezegun
> +    pytest-mock
> +    pytest-timeout
> +    pytestCheckHook
> +  ];
> +
> +  preCheck = "export HOME=$(mktemp -d)";

```suggestion
  preCheck = ''
    export HOME=$(mktemp -d)
  '';
```
