From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dunamai: init at 1.10.0
Date: Sat, 19 Mar 2022 09:44:47 +0000
Message-ID: <164784.rc830464359@nixpkgs.nixlore.dev>
In-Reply-To: <164784.patch.fa9ee43d7f17@nixpkgs.nixlore.dev>
References: <164784@nixpkgs.nixlore.dev> <164784.patch.fa9ee43d7f17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164784#discussion_r830464359
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dunamai/default.nix b/pkgs/development/python-modules/dunamai/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +, packaging
> +, pytestCheckHook
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "dunamai";
> +  version = "1.10.0";
> +  format = "pyproject";

Only Python > 3.5 is [supported](https://github.com/mtkennerly/dunamai/blob/master/pyproject.toml#L20). As all
 Python releases < 3.7 are EOL, I suggest to set it 3.7 (can always be adjusted if one confirm that the module works.).
```suggestion
  format = "pyproject";

  disabled = pythonOlder "3.7";
```
