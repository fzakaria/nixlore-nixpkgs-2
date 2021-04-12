From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sqlalchemy: 1.3.23 -> 1.4.7
Date: Mon, 12 Apr 2021 19:34:19 +0000
Message-ID: <119232.rc611900547@nixpkgs.nixlore.dev>
In-Reply-To: <119232.patch.b56b10fc2369@nixpkgs.nixlore.dev>
References: <119232@nixpkgs.nixlore.dev> <119232.patch.b56b10fc2369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119232#discussion_r611900547
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlalchemy/default.nix b/pkgs/development/python-modules/sqlalchemy/default.nix
> @@ -30,14 +27,17 @@ buildPythonPackage rec {
>  
>    pytestFlagsArray = [ "-n auto" ];
>  
> +  propagatedBuildInputs = lib.optional isPy3k greenlet

```suggestion
  propagatedBuildInputs = [ greenlet ]
```
Only ``py3.X`` is supported (by disable), so the optional is not needed.
