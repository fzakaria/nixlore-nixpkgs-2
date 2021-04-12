From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sqlalchemy: 1.3.23 -> 1.4.7
Date: Mon, 12 Apr 2021 15:24:38 +0000
Message-ID: <119232.rc611728693@nixpkgs.nixlore.dev>
In-Reply-To: <119232.patch.b56b10fc2369@nixpkgs.nixlore.dev>
References: <119232@nixpkgs.nixlore.dev> <119232.patch.b56b10fc2369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119232#discussion_r611728693
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlalchemy/default.nix b/pkgs/development/python-modules/sqlalchemy/default.nix
> @@ -30,14 +25,16 @@ buildPythonPackage rec {
> [...]
>      sed -e 's:--max-worker-restart=5::g' -i setup.cfg
>    '';
>  
>    dontUseSetuptoolsCheck = true;
>  
>    # disable mem-usage tests on mac, has trouble serializing pickle files
> -  disabledTests = lib.optionals isPy35 [ "exception_persistent_flush_py3k "]
> +  disabledTests = lib.optionals isPy3k [ "exception_persistent_flush_py3k "]

```suggestion
  disabledTests = [ "exception_persistent_flush_py3k "]
```
